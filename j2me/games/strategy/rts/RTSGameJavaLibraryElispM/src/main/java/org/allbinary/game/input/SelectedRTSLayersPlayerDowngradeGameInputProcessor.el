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

(defclass SelectedRTSLayersPlayerDowngradeGameInputProcessor (SelectedRTSLayersPlayerGameInputProcessor)
  ())

    
(defun SelectedRTSLayersPlayerDowngradeGameInputProcessor.jnew_1 (l_selectedRTSLayersPlayerGameInput)
  (let ((this (make-instance 'SelectedRTSLayersPlayerDowngradeGameInputProcessor)))
    (SelectedRTSLayersPlayerDowngradeGameInputProcessor.jinit_1 this l_selectedRTSLayersPlayerGameInput)
    this))

(defun SelectedRTSLayersPlayerDowngradeGameInputProcessor.jinit_1 (this l_selectedRTSLayersPlayerGameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "SelectedRTSLayersPlayerGameInputProcessor" 1 this l_selectedRTSLayersPlayerGameInput) nil)))
  this)

    
(unless (fboundp 'jm_processEvent_2) (cl-defgeneric jm_processEvent_2 (this p1 p2)))
(cl-defmethod jm_processEvent_2 ((this SelectedRTSLayersPlayerDowngradeGameInputProcessor) l_allbinaryLayerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (jm_downgrade_0 (JR.lexicalField this 'f_selectedRTSLayersPlayerGameInput)))))
(JR.inheritStatics "SelectedRTSLayersPlayerDowngradeGameInputProcessor" "SelectedRTSLayersPlayerGameInputProcessor")


(JR.classPackage "SelectedRTSLayersPlayerDowngradeGameInputProcessor" "org.allbinary.game.input")

