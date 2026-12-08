;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass LastDisplayChangeEventHandler (BasicEventHandler)
  ())

(defvar LastDisplayChangeEventHandler.jcell_SINGLETON :jnone)
(defun LastDisplayChangeEventHandler.jstatic_SINGLETON ()
  (when (eq LastDisplayChangeEventHandler.jcell_SINGLETON :jnone) (setq LastDisplayChangeEventHandler.jcell_SINGLETON nil) (setq LastDisplayChangeEventHandler.jcell_SINGLETON (LastDisplayChangeEventHandler.jnew_0)))
  LastDisplayChangeEventHandler.jcell_SINGLETON)
(defun LastDisplayChangeEventHandler.jset_SINGLETON (value) (setq LastDisplayChangeEventHandler.jcell_SINGLETON value))
(gv-define-simple-setter LastDisplayChangeEventHandler.jstatic_SINGLETON LastDisplayChangeEventHandler.jset_SINGLETON)

    
(defun LastDisplayChangeEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LastDisplayChangeEventHandler.jstatic_SINGLETON)))))

    
(defun LastDisplayChangeEventHandler.jnew_0 ()
  (let ((this (make-instance 'LastDisplayChangeEventHandler)))
    (LastDisplayChangeEventHandler.jinit_0 this)
    this))

(defun LastDisplayChangeEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this LastDisplayChangeEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_displayChangeEventListener)
    (cl-block jreturn
        (setf l_displayChangeEventListener l_eventListenerInterface)
        (jm_onDisplayChangeEvent_1 l_displayChangeEventListener l_eventObject)))))
(JR.inheritStatics "LastDisplayChangeEventHandler" "BasicEventHandler")


(JR.classPackage "LastDisplayChangeEventHandler" "org.allbinary.graphics.displayable.event")

