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

(defclass SelectedRTSLayersPlayerUpgradeGameInputProcessor (SelectedRTSLayersPlayerGameInputProcessor)
  ())

    
(defun SelectedRTSLayersPlayerUpgradeGameInputProcessor.jnew_1 (l_selectedRTSLayersPlayerGameInput)
  (let ((this (make-instance 'SelectedRTSLayersPlayerUpgradeGameInputProcessor)))
    (SelectedRTSLayersPlayerUpgradeGameInputProcessor.jinit_1 this l_selectedRTSLayersPlayerGameInput)
    this))

(defun SelectedRTSLayersPlayerUpgradeGameInputProcessor.jinit_1 (this l_selectedRTSLayersPlayerGameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "SelectedRTSLayersPlayerGameInputProcessor" 1 this l_selectedRTSLayersPlayerGameInput) nil)))
  this)

    
(unless (fboundp 'jm_processEvent_2) (cl-defgeneric jm_processEvent_2 (this p1 p2)))
(cl-defmethod jm_processEvent_2 ((this SelectedRTSLayersPlayerUpgradeGameInputProcessor) l_allbinaryLayerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (jm_upgrade_0 (JR.lexicalField this 'f_selectedRTSLayersPlayerGameInput)))))
(JR.inheritStatics "SelectedRTSLayersPlayerUpgradeGameInputProcessor" "SelectedRTSLayersPlayerGameInputProcessor")


(JR.classPackage "SelectedRTSLayersPlayerUpgradeGameInputProcessor" "org.allbinary.game.input")

