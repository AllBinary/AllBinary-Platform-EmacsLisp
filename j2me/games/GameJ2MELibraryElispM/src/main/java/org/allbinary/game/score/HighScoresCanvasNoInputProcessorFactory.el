;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.score

(defclass HighScoresCanvasNoInputProcessorFactory (JObject)
  ())

(JR.registerInterfaces (quote HighScoresCanvasNoInputProcessorFactory) (quote (HighScoresCanvasInputProcessorFactoryInterface )))

(defun HighScoresCanvasNoInputProcessorFactory.jnew_0 ()
  (let ((this (make-instance 'HighScoresCanvasNoInputProcessorFactory)))
    (HighScoresCanvasNoInputProcessorFactory.jinit_0 this)
    this))

(defun HighScoresCanvasNoInputProcessorFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this HighScoresCanvasNoInputProcessorFactory) l_highScoresCanvas)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HighScoresCanvasInputProcessor.jnew_1 l_highScoresCanvas)))))
(JR.inheritStatics "HighScoresCanvasNoInputProcessorFactory" "HighScoresCanvasInputProcessorFactoryInterface")


(JR.classPackage "HighScoresCanvasNoInputProcessorFactory" "org.allbinary.game.score")

