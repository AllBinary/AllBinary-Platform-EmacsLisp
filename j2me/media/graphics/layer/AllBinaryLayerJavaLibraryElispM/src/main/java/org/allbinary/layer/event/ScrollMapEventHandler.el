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
;;;; package org.allbinary.layer.event

(defclass ScrollMapEventHandler (BasicEventHandler)
  ())

(defvar ScrollMapEventHandler.jcell_SINGLETON :jnone)
(defun ScrollMapEventHandler.jstatic_SINGLETON ()
  (when (eq ScrollMapEventHandler.jcell_SINGLETON :jnone) (setq ScrollMapEventHandler.jcell_SINGLETON nil) (setq ScrollMapEventHandler.jcell_SINGLETON (ScrollMapEventHandler.jnew_0)))
  ScrollMapEventHandler.jcell_SINGLETON)
(defun ScrollMapEventHandler.jset_SINGLETON (value) (setq ScrollMapEventHandler.jcell_SINGLETON value))
(gv-define-simple-setter ScrollMapEventHandler.jstatic_SINGLETON ScrollMapEventHandler.jset_SINGLETON)

    
(defun ScrollMapEventHandler.jnew_0 ()
  (let ((this (make-instance 'ScrollMapEventHandler)))
    (ScrollMapEventHandler.jinit_0 this)
    this))

(defun ScrollMapEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ScrollMapEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ScrollMapEventHandler.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this ScrollMapEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_scrollMapEventListenerInterface)
    (cl-block jreturn
        (setf l_scrollMapEventListenerInterface l_eventListenerInterface)
        (jm_onMoveEvent_1 l_scrollMapEventListenerInterface l_eventObject)))))
(JR.inheritStatics "ScrollMapEventHandler" "BasicEventHandler")


(JR.classPackage "ScrollMapEventHandler" "org.allbinary.layer.event")

