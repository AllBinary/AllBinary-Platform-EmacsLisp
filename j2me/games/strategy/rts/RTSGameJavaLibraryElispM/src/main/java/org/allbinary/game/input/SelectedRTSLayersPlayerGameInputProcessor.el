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

(defclass SelectedRTSLayersPlayerGameInputProcessor (GameInputProcessor)
  ((f_selectedRTSLayersPlayerGameInput :initform nil)))

    
(defun SelectedRTSLayersPlayerGameInputProcessor.jnew_1 (l_selectedRTSLayersPlayerGameInput)
  (let ((this (make-instance 'SelectedRTSLayersPlayerGameInputProcessor)))
    (SelectedRTSLayersPlayerGameInputProcessor.jinit_1 this l_selectedRTSLayersPlayerGameInput)
    this))

(defun SelectedRTSLayersPlayerGameInputProcessor.jinit_1 (this l_selectedRTSLayersPlayerGameInput)
  (JR.superInit "GameInputProcessor" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_selectedRTSLayersPlayerGameInput) l_selectedRTSLayersPlayerGameInput)))
  this)
(JR.inheritStatics "SelectedRTSLayersPlayerGameInputProcessor" "GameInputProcessor")


(JR.classPackage "SelectedRTSLayersPlayerGameInputProcessor" "org.allbinary.game.input")

