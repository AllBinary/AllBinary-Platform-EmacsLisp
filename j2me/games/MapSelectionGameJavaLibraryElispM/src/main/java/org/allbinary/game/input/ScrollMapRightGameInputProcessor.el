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
;;;; package org.allbinary.game.input

(defclass ScrollMapRightGameInputProcessor (ScrollMapGameInputProcessor)
  ())

    
(defun ScrollMapRightGameInputProcessor.jnew_1 (l_scrollMapPlayerGameInput)
  (let ((this (make-instance 'ScrollMapRightGameInputProcessor)))
    (ScrollMapRightGameInputProcessor.jinit_1 this l_scrollMapPlayerGameInput)
    this))

(defun ScrollMapRightGameInputProcessor.jinit_1 (this l_scrollMapPlayerGameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ScrollMapGameInputProcessor" 1 this l_scrollMapPlayerGameInput) nil)))
  this)

    
(unless (fboundp 'jm_processEvent_2) (cl-defgeneric jm_processEvent_2 (this p1 p2)))
(cl-defmethod jm_processEvent_2 ((this ScrollMapRightGameInputProcessor) l_allbinaryLayerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (jm_right_0 (JR.lexicalField this 'f_scrollMapPlayerGameInput)))))
(JR.inheritStatics "ScrollMapRightGameInputProcessor" "ScrollMapGameInputProcessor")


(JR.classPackage "ScrollMapRightGameInputProcessor" "org.allbinary.game.input")

