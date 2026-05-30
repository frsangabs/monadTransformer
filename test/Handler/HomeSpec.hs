{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedStrings #-}
module Handler.HomeSpec (spec) where

import TestImport

spec :: Spec
spec = withApp $ do
    describe "content pages" $ do
        it "loads the six Yesod pages" $ do
            get HomeR
            statusIs 200
            bodyContains "Monad Transformers em Haskell"

            get MaybeTR
            statusIs 200
            bodyContains "MaybeT"

            get ReaderTR
            statusIs 200
            bodyContains "ReaderT"

            get StateTR
            statusIs 200
            bodyContains "StateT"

            get ComposicaoR
            statusIs 200
            bodyContains "Composição"

            get BancoR
            statusIs 200
            bodyContains "Banco de exemplos"
