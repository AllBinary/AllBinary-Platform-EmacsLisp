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
;;;; package org.allbinary.graphics.displayable.event

(defclass DisplayChangeEventHandler (BasicEventHandler)
  ())

(defvar DisplayChangeEventHandler.jcell_SINGLETON :jnone)
(defun DisplayChangeEventHandler.jstatic_SINGLETON ()
  (when (eq DisplayChangeEventHandler.jcell_SINGLETON :jnone) (setq DisplayChangeEventHandler.jcell_SINGLETON nil) (setq DisplayChangeEventHandler.jcell_SINGLETON (DisplayChangeEventHandler.jnew_0)))
  DisplayChangeEventHandler.jcell_SINGLETON)
(defun DisplayChangeEventHandler.jset_SINGLETON (value) (setq DisplayChangeEventHandler.jcell_SINGLETON value))
(gv-define-simple-setter DisplayChangeEventHandler.jstatic_SINGLETON DisplayChangeEventHandler.jset_SINGLETON)

    
(defun DisplayChangeEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DisplayChangeEventHandler.jstatic_SINGLETON)))))

    
(defun DisplayChangeEventHandler.jnew_0 ()
  (let ((this (make-instance 'DisplayChangeEventHandler)))
    (DisplayChangeEventHandler.jinit_0 this)
    this))

(defun DisplayChangeEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this DisplayChangeEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_displayChangeEventListener)
    (cl-block jreturn
        (setf l_displayChangeEventListener l_eventListenerInterface)
        (jm_onDisplayChangeEvent_1 l_displayChangeEventListener l_eventObject)))))
(JR.inheritStatics "DisplayChangeEventHandler" "BasicEventHandler")


(JR.classPackage "DisplayChangeEventHandler" "org.allbinary.graphics.displayable.event")

