{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE TypeFamilies #-}
module Handler.ConceitosFundamentais where

import Import

getConceitosFundamentaisR :: Handler Html
getConceitosFundamentaisR = defaultLayout $ do
    setTitle "Conceitos Fundamentais - Monad Transformers"
    $(widgetFile "conceitosfundamentais")
