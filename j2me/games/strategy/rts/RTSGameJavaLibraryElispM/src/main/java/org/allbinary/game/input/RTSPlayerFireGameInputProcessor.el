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

(defclass RTSPlayerFireGameInputProcessor (RTSPlayerGameInputProcessor)
  ())

    
(defun RTSPlayerFireGameInputProcessor.jnew_1 (l_rtsPlayerGameInput)
  (let ((this (make-instance 'RTSPlayerFireGameInputProcessor)))
    (RTSPlayerFireGameInputProcessor.jinit_1 this l_rtsPlayerGameInput)
    this))

(defun RTSPlayerFireGameInputProcessor.jinit_1 (this l_rtsPlayerGameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RTSPlayerGameInputProcessor" 1 this l_rtsPlayerGameInput) nil)))
  this)

    
(unless (fboundp 'jm_processEvent_2) (cl-defgeneric jm_processEvent_2 (this p1 p2)))
(cl-defmethod jm_processEvent_2 ((this RTSPlayerFireGameInputProcessor) l_allbinaryLayerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (jm_addForRemoval_1 (JR.lexicalField this 'f_rtsPlayerGameInput) l_gameKeyEvent))))
(JR.inheritStatics "RTSPlayerFireGameInputProcessor" "RTSPlayerGameInputProcessor")


(JR.classPackage "RTSPlayerFireGameInputProcessor" "org.allbinary.game.input")

