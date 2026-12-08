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

(defclass HighScoresCanvasChangeLevelInputProcessorFactory (JObject)
  ())

(JR.registerInterfaces (quote HighScoresCanvasChangeLevelInputProcessorFactory) (quote (HighScoresCanvasInputProcessorFactoryInterface )))

(defun HighScoresCanvasChangeLevelInputProcessorFactory.jnew_0 ()
  (let ((this (make-instance 'HighScoresCanvasChangeLevelInputProcessorFactory)))
    (HighScoresCanvasChangeLevelInputProcessorFactory.jinit_0 this)
    this))

(defun HighScoresCanvasChangeLevelInputProcessorFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this HighScoresCanvasChangeLevelInputProcessorFactory) l_highScoresCanvas)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HighScoresCanvasLevelChangeInputProcessor.jnew_1 l_highScoresCanvas)))))
(JR.inheritStatics "HighScoresCanvasChangeLevelInputProcessorFactory" "HighScoresCanvasInputProcessorFactoryInterface")


(JR.classPackage "HighScoresCanvasChangeLevelInputProcessorFactory" "org.allbinary.game.score")

