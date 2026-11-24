library(httr2)
library(R6)
library(reticulate)

use_condaenv(condaenv = "myenv")
scripts <-import("agent") 

scripts$OLLAMA_HOST
scripts$chat(scripts$OLLAMA_HOST, as.integer(scripts$OLLAMA_PORT))



Ollama <- R6::R6Class(
  "Ollama",

  public = list(

    start = function() {

      check <- system2( "curl", c("-s", "http://localhost:11434/api/tags"), stdout = FALSE) #nolint

      if (length(check) > 0) {
        message("Ollama is already running.")
        return(invisible(TRUE))
      }

      system2("ollama", "serve", wait = FALSE)

      for (i in 1:20) {
        sys.sleep(0.5)
        check <- system2( "curl", c("-s", "http://localhost:11434/api/tags"), stdout = FALSE) #nolint

        if (length(check) > 0) {
          message("Ollama started.")
          return(invisible(TRUE))
        }
      }
      stop("Ollama failed to start.")
    },
    stop = function() {
      system("pkill ollama")
    }

  )
)


response <- request("http://localhost:11434/api/chat") |>
  req_body_json(list(
    model = "llama3.1:latest",
    messages = list(
      list(
        role = "user",
        content = "Say hello"
      )
    ),
    stream = FALSE
  )) |>
  req_perform()

response
result <- resp_body_json(response)

result$message$content

ollama <- Ollama$new()
ollama$start()
ollama$stop()
