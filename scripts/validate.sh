#!/bin/bash
# Fail the deployment if the page is not being served
sleep 2
curl -fs http://localhost/ | grep -q "23MDBCS341"
