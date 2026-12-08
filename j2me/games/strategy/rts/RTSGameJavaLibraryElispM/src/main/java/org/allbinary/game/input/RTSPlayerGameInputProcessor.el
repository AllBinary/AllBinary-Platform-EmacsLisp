;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.input

(defclass RTSPlayerGameInputProcessor (GameInputProcessor)
  ((f_rtsPlayerGameInput :initform nil)))

    
(defun RTSPlayerGameInputProcessor.jnew_1 (l_rtsPlayerGameInput)
  (let ((this (make-instance 'RTSPlayerGameInputProcessor)))
    (RTSPlayerGameInputProcessor.jinit_1 this l_rtsPlayerGameInput)
    this))

(defun RTSPlayerGameInputProcessor.jinit_1 (this l_rtsPlayerGameInput)
  (JR.superInit "GameInputProcessor" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rtsPlayerGameInput) l_rtsPlayerGameInput)))
  this)
(JR.inheritStatics "RTSPlayerGameInputProcessor" "GameInputProcessor")


(JR.classPackage "RTSPlayerGameInputProcessor" "org.allbinary.game.input")

