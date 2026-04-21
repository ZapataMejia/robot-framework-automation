*** Settings ***
Documentation    Global configuration: URLs, credentials and browser settings.
...              Values come from environment variables (.env) with safe defaults
...              so the suite runs out-of-the-box against public demo apps.
Library          OperatingSystem
Library          String


*** Variables ***
${BASE_URL}             %{BASE_URL=https://www.saucedemo.com}
${DEFAULT_USERNAME}     %{DEFAULT_USERNAME=standard_user}
${DEFAULT_PASSWORD}     %{DEFAULT_PASSWORD=secret_sauce}

${API_BASE_URL}         %{API_BASE_URL=https://jsonplaceholder.typicode.com}
${API_TIMEOUT}          %{API_TIMEOUT=10}

${BROWSER}              %{BROWSER=chromium}
${HEADLESS}             %{HEADLESS=true}
${VIEWPORT_WIDTH}       %{VIEWPORT_WIDTH=1920}
${VIEWPORT_HEIGHT}      %{VIEWPORT_HEIGHT=1080}
${SLOWMO}               %{SLOWMO=0}

${DEFAULT_TIMEOUT}      10s
