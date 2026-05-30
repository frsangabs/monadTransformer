{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE TypeFamilies #-}
module Handler.Home where

import Import

-- This is a handler function for the GET request method on the HomeR
-- resource pattern. All of your resource patterns are defined in
-- config/routes.yesodroutes
--
-- Redirect to IntroducaoR to make it the homepage
getHomeR :: Handler Html
getHomeR = redirect IntroducaoR

-- Handle POST requests by redirecting to IntroducaoR as well
postHomeR :: Handler Html
postHomeR = redirect IntroducaoR
