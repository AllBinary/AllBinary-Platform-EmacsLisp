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
;;;; package org.allbinary.graphics.displayable.screen

(defclass ScreenRepaintUtil (JObject)
  ())

(defun ScreenRepaintUtil.jnew_0 ()
  (let ((this (make-instance 'ScreenRepaintUtil)))
    (ScreenRepaintUtil.jinit_0 this)
    this))

(defun ScreenRepaintUtil.jinit_0 (this)
  this)

    
(defun ScreenRepaintUtil.jm_repaint_1 (l_displayable)
  (let (l_canvas)
    (cl-block jreturn
        (setf l_canvas l_displayable)
        (jm_repaint_0 l_canvas))))


(JR.classPackage "ScreenRepaintUtil" "org.allbinary.graphics.displayable.screen")

