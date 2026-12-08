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
;;;; package org.allbinary.log

(defclass LOGGING (JObject)
  ((f_name :initform nil)))

(defvar LOGGING.jcell_logging :jnone)
(defun LOGGING.jstatic_logging ()
  (when (eq LOGGING.jcell_logging :jnone) (setq LOGGING.jcell_logging nil) (setq LOGGING.jcell_logging (BasicArrayListD.jnew_0)))
  LOGGING.jcell_logging)
(defun LOGGING.jset_logging (value) (setq LOGGING.jcell_logging value))
(gv-define-simple-setter LOGGING.jstatic_logging LOGGING.jset_logging)

(defvar LOGGING.jcell_GRAPHICSPAINT :jnone)
(defun LOGGING.jstatic_GRAPHICSPAINT ()
  (when (eq LOGGING.jcell_GRAPHICSPAINT :jnone) (setq LOGGING.jcell_GRAPHICSPAINT nil) (setq LOGGING.jcell_GRAPHICSPAINT (LOGGING.jnew_1 "Graphics Paint")))
  LOGGING.jcell_GRAPHICSPAINT)
(defun LOGGING.jset_GRAPHICSPAINT (value) (setq LOGGING.jcell_GRAPHICSPAINT value))
(gv-define-simple-setter LOGGING.jstatic_GRAPHICSPAINT LOGGING.jset_GRAPHICSPAINT)

(defvar LOGGING.jcell_GRAPHICSCREATION :jnone)
(defun LOGGING.jstatic_GRAPHICSCREATION ()
  (when (eq LOGGING.jcell_GRAPHICSCREATION :jnone) (setq LOGGING.jcell_GRAPHICSCREATION nil) (setq LOGGING.jcell_GRAPHICSCREATION (LOGGING.jnew_1 "Graphics Creation")))
  LOGGING.jcell_GRAPHICSCREATION)
(defun LOGGING.jset_GRAPHICSCREATION (value) (setq LOGGING.jcell_GRAPHICSCREATION value))
(gv-define-simple-setter LOGGING.jstatic_GRAPHICSCREATION LOGGING.jset_GRAPHICSCREATION)

(defvar LOGGING.jcell_GRAPHICSDELETION :jnone)
(defun LOGGING.jstatic_GRAPHICSDELETION ()
  (when (eq LOGGING.jcell_GRAPHICSDELETION :jnone) (setq LOGGING.jcell_GRAPHICSDELETION nil) (setq LOGGING.jcell_GRAPHICSDELETION (LOGGING.jnew_1 "Graphics Deletion")))
  LOGGING.jcell_GRAPHICSDELETION)
(defun LOGGING.jset_GRAPHICSDELETION (value) (setq LOGGING.jcell_GRAPHICSDELETION value))
(gv-define-simple-setter LOGGING.jstatic_GRAPHICSDELETION LOGGING.jset_GRAPHICSDELETION)

(defvar LOGGING.jcell_LOADINGERROR :jnone)
(defun LOGGING.jstatic_LOADINGERROR ()
  (when (eq LOGGING.jcell_LOADINGERROR :jnone) (setq LOGGING.jcell_LOADINGERROR nil) (setq LOGGING.jcell_LOADINGERROR (LOGGING.jnew_1 "Loading Error")))
  LOGGING.jcell_LOADINGERROR)
(defun LOGGING.jset_LOADINGERROR (value) (setq LOGGING.jcell_LOADINGERROR value))
(gv-define-simple-setter LOGGING.jstatic_LOADINGERROR LOGGING.jset_LOADINGERROR)

(defvar LOGGING.jcell_MENUEVENT :jnone)
(defun LOGGING.jstatic_MENUEVENT ()
  (when (eq LOGGING.jcell_MENUEVENT :jnone) (setq LOGGING.jcell_MENUEVENT nil) (setq LOGGING.jcell_MENUEVENT (LOGGING.jnew_1 "Menu Action Event")))
  LOGGING.jcell_MENUEVENT)
(defun LOGGING.jset_MENUEVENT (value) (setq LOGGING.jcell_MENUEVENT value))
(gv-define-simple-setter LOGGING.jstatic_MENUEVENT LOGGING.jset_MENUEVENT)

(defvar LOGGING.jcell_MOUSEEVENT :jnone)
(defun LOGGING.jstatic_MOUSEEVENT ()
  (when (eq LOGGING.jcell_MOUSEEVENT :jnone) (setq LOGGING.jcell_MOUSEEVENT nil) (setq LOGGING.jcell_MOUSEEVENT (LOGGING.jnew_1 "Mouse Action Event")))
  LOGGING.jcell_MOUSEEVENT)
(defun LOGGING.jset_MOUSEEVENT (value) (setq LOGGING.jcell_MOUSEEVENT value))
(gv-define-simple-setter LOGGING.jstatic_MOUSEEVENT LOGGING.jset_MOUSEEVENT)

(defvar LOGGING.jcell_KEYEVENT :jnone)
(defun LOGGING.jstatic_KEYEVENT ()
  (when (eq LOGGING.jcell_KEYEVENT :jnone) (setq LOGGING.jcell_KEYEVENT nil) (setq LOGGING.jcell_KEYEVENT (LOGGING.jnew_1 "Keyboard Action Event")))
  LOGGING.jcell_KEYEVENT)
(defun LOGGING.jset_KEYEVENT (value) (setq LOGGING.jcell_KEYEVENT value))
(gv-define-simple-setter LOGGING.jstatic_KEYEVENT LOGGING.jset_KEYEVENT)

(defvar LOGGING.jcell_ACTIONEVENT :jnone)
(defun LOGGING.jstatic_ACTIONEVENT ()
  (when (eq LOGGING.jcell_ACTIONEVENT :jnone) (setq LOGGING.jcell_ACTIONEVENT nil) (setq LOGGING.jcell_ACTIONEVENT (LOGGING.jnew_1 "Action Event")))
  LOGGING.jcell_ACTIONEVENT)
(defun LOGGING.jset_ACTIONEVENT (value) (setq LOGGING.jcell_ACTIONEVENT value))
(gv-define-simple-setter LOGGING.jstatic_ACTIONEVENT LOGGING.jset_ACTIONEVENT)

(defvar LOGGING.jcell_ADJUSTMENTEVENT :jnone)
(defun LOGGING.jstatic_ADJUSTMENTEVENT ()
  (when (eq LOGGING.jcell_ADJUSTMENTEVENT :jnone) (setq LOGGING.jcell_ADJUSTMENTEVENT nil) (setq LOGGING.jcell_ADJUSTMENTEVENT (LOGGING.jnew_1 "Adjustment Action Event")))
  LOGGING.jcell_ADJUSTMENTEVENT)
(defun LOGGING.jset_ADJUSTMENTEVENT (value) (setq LOGGING.jcell_ADJUSTMENTEVENT value))
(gv-define-simple-setter LOGGING.jstatic_ADJUSTMENTEVENT LOGGING.jset_ADJUSTMENTEVENT)

(defvar LOGGING.jcell_COMPONENTEVENT :jnone)
(defun LOGGING.jstatic_COMPONENTEVENT ()
  (when (eq LOGGING.jcell_COMPONENTEVENT :jnone) (setq LOGGING.jcell_COMPONENTEVENT nil) (setq LOGGING.jcell_COMPONENTEVENT (LOGGING.jnew_1 "Component Action Event")))
  LOGGING.jcell_COMPONENTEVENT)
(defun LOGGING.jset_COMPONENTEVENT (value) (setq LOGGING.jcell_COMPONENTEVENT value))
(gv-define-simple-setter LOGGING.jstatic_COMPONENTEVENT LOGGING.jset_COMPONENTEVENT)

(defvar LOGGING.jcell_CONTAINEREVENT :jnone)
(defun LOGGING.jstatic_CONTAINEREVENT ()
  (when (eq LOGGING.jcell_CONTAINEREVENT :jnone) (setq LOGGING.jcell_CONTAINEREVENT nil) (setq LOGGING.jcell_CONTAINEREVENT (LOGGING.jnew_1 "Container Action Event")))
  LOGGING.jcell_CONTAINEREVENT)
(defun LOGGING.jset_CONTAINEREVENT (value) (setq LOGGING.jcell_CONTAINEREVENT value))
(gv-define-simple-setter LOGGING.jstatic_CONTAINEREVENT LOGGING.jset_CONTAINEREVENT)

(defvar LOGGING.jcell_FOCUSEVENT :jnone)
(defun LOGGING.jstatic_FOCUSEVENT ()
  (when (eq LOGGING.jcell_FOCUSEVENT :jnone) (setq LOGGING.jcell_FOCUSEVENT nil) (setq LOGGING.jcell_FOCUSEVENT (LOGGING.jnew_1 "Focus Action Event")))
  LOGGING.jcell_FOCUSEVENT)
(defun LOGGING.jset_FOCUSEVENT (value) (setq LOGGING.jcell_FOCUSEVENT value))
(gv-define-simple-setter LOGGING.jstatic_FOCUSEVENT LOGGING.jset_FOCUSEVENT)

(defvar LOGGING.jcell_HIERARCHYEVENT :jnone)
(defun LOGGING.jstatic_HIERARCHYEVENT ()
  (when (eq LOGGING.jcell_HIERARCHYEVENT :jnone) (setq LOGGING.jcell_HIERARCHYEVENT nil) (setq LOGGING.jcell_HIERARCHYEVENT (LOGGING.jnew_1 "Hierarchy Action Event")))
  LOGGING.jcell_HIERARCHYEVENT)
(defun LOGGING.jset_HIERARCHYEVENT (value) (setq LOGGING.jcell_HIERARCHYEVENT value))
(gv-define-simple-setter LOGGING.jstatic_HIERARCHYEVENT LOGGING.jset_HIERARCHYEVENT)

(defvar LOGGING.jcell_INPUTEVENT :jnone)
(defun LOGGING.jstatic_INPUTEVENT ()
  (when (eq LOGGING.jcell_INPUTEVENT :jnone) (setq LOGGING.jcell_INPUTEVENT nil) (setq LOGGING.jcell_INPUTEVENT (LOGGING.jnew_1 "Input Action Event")))
  LOGGING.jcell_INPUTEVENT)
(defun LOGGING.jset_INPUTEVENT (value) (setq LOGGING.jcell_INPUTEVENT value))
(gv-define-simple-setter LOGGING.jstatic_INPUTEVENT LOGGING.jset_INPUTEVENT)

(defvar LOGGING.jcell_INVOCATIONEVENT :jnone)
(defun LOGGING.jstatic_INVOCATIONEVENT ()
  (when (eq LOGGING.jcell_INVOCATIONEVENT :jnone) (setq LOGGING.jcell_INVOCATIONEVENT nil) (setq LOGGING.jcell_INVOCATIONEVENT (LOGGING.jnew_1 "Invocation Action Event")))
  LOGGING.jcell_INVOCATIONEVENT)
(defun LOGGING.jset_INVOCATIONEVENT (value) (setq LOGGING.jcell_INVOCATIONEVENT value))
(gv-define-simple-setter LOGGING.jstatic_INVOCATIONEVENT LOGGING.jset_INVOCATIONEVENT)

(defvar LOGGING.jcell_ITEMEVENT :jnone)
(defun LOGGING.jstatic_ITEMEVENT ()
  (when (eq LOGGING.jcell_ITEMEVENT :jnone) (setq LOGGING.jcell_ITEMEVENT nil) (setq LOGGING.jcell_ITEMEVENT (LOGGING.jnew_1 "Item Action Event")))
  LOGGING.jcell_ITEMEVENT)
(defun LOGGING.jset_ITEMEVENT (value) (setq LOGGING.jcell_ITEMEVENT value))
(gv-define-simple-setter LOGGING.jstatic_ITEMEVENT LOGGING.jset_ITEMEVENT)

(defvar LOGGING.jcell_PAINTEVENT :jnone)
(defun LOGGING.jstatic_PAINTEVENT ()
  (when (eq LOGGING.jcell_PAINTEVENT :jnone) (setq LOGGING.jcell_PAINTEVENT nil) (setq LOGGING.jcell_PAINTEVENT (LOGGING.jnew_1 "Paint Action Event")))
  LOGGING.jcell_PAINTEVENT)
(defun LOGGING.jset_PAINTEVENT (value) (setq LOGGING.jcell_PAINTEVENT value))
(gv-define-simple-setter LOGGING.jstatic_PAINTEVENT LOGGING.jset_PAINTEVENT)

(defvar LOGGING.jcell_TEXTEVENT :jnone)
(defun LOGGING.jstatic_TEXTEVENT ()
  (when (eq LOGGING.jcell_TEXTEVENT :jnone) (setq LOGGING.jcell_TEXTEVENT nil) (setq LOGGING.jcell_TEXTEVENT (LOGGING.jnew_1 "Text Action Event")))
  LOGGING.jcell_TEXTEVENT)
(defun LOGGING.jset_TEXTEVENT (value) (setq LOGGING.jcell_TEXTEVENT value))
(gv-define-simple-setter LOGGING.jstatic_TEXTEVENT LOGGING.jset_TEXTEVENT)

(defvar LOGGING.jcell_WINDOWEVENT :jnone)
(defun LOGGING.jstatic_WINDOWEVENT ()
  (when (eq LOGGING.jcell_WINDOWEVENT :jnone) (setq LOGGING.jcell_WINDOWEVENT nil) (setq LOGGING.jcell_WINDOWEVENT (LOGGING.jnew_1 "Window Action Event")))
  LOGGING.jcell_WINDOWEVENT)
(defun LOGGING.jset_WINDOWEVENT (value) (setq LOGGING.jcell_WINDOWEVENT value))
(gv-define-simple-setter LOGGING.jstatic_WINDOWEVENT LOGGING.jset_WINDOWEVENT)

    
(defun LOGGING.jnew_1 (l_value)
  (let ((this (make-instance 'LOGGING)))
    (LOGGING.jinit_1 this l_value)
    this))

(defun LOGGING.jinit_1 (this l_value)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_value)
        (jm_add_1 (LOGGING.jstatic_logging) l_value)))
  this)

    
(defun LOGGING.jm_contains_1 (l_logType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_contains_1 (LOGGING.jstatic_logging) (jm_toString_0 l_logType))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this LOGGING))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))


(JR.classPackage "LOGGING" "org.allbinary.log")

