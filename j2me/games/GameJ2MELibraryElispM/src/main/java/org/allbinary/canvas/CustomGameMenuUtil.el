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
;;;; package org.allbinary.canvas

(defclass CustomGameMenuUtil (JObject)
  ())

(defun CustomGameMenuUtil.jnew_0 ()
  (let ((this (make-instance 'CustomGameMenuUtil)))
    (CustomGameMenuUtil.jinit_0 this)
    this))

(defun CustomGameMenuUtil.jinit_0 (this)
  this)

    
(defun CustomGameMenuUtil.jm_add_1 (l_canvas)
  (let (l_gameCommandsFactory)
    (cl-block jreturn
        (setf l_gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (if (AppletUtil.jm_isAppletLoader_1 l_canvas)
            (progn
            nil)
            (if (J2MEUtil.jm_isHTML_0)
            (progn
            nil)
            (progn
            (jm_addCommand_1 l_canvas (slot-value l_gameCommandsFactory 'f_EXIT_COMMAND))))))))


(JR.classPackage "CustomGameMenuUtil" "org.allbinary.canvas")

