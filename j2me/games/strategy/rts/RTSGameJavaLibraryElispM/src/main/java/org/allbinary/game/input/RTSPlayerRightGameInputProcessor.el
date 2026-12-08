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

(defclass RTSPlayerRightGameInputProcessor (RTSPlayerGameInputProcessor)
  ())

    
(defun RTSPlayerRightGameInputProcessor.jnew_1 (l_rtsPlayerGameInput)
  (let ((this (make-instance 'RTSPlayerRightGameInputProcessor)))
    (RTSPlayerRightGameInputProcessor.jinit_1 this l_rtsPlayerGameInput)
    this))

(defun RTSPlayerRightGameInputProcessor.jinit_1 (this l_rtsPlayerGameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RTSPlayerGameInputProcessor" 1 this l_rtsPlayerGameInput) nil)))
  this)

    
(unless (fboundp 'jm_processEvent_2) (cl-defgeneric jm_processEvent_2 (this p1 p2)))
(cl-defmethod jm_processEvent_2 ((this RTSPlayerRightGameInputProcessor) l_allbinaryLayerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (jm_right_0 (JR.lexicalField this 'f_rtsPlayerGameInput)))))
(JR.inheritStatics "RTSPlayerRightGameInputProcessor" "RTSPlayerGameInputProcessor")


(JR.classPackage "RTSPlayerRightGameInputProcessor" "org.allbinary.game.input")

