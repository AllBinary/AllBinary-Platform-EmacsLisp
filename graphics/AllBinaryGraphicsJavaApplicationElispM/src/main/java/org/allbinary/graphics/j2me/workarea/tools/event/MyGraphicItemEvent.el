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
;;;; package org.allbinary.graphics.j2me.workarea.tools.event

(defclass MyGraphicItemEvent (EventObject)
  ())

    
(defun MyGraphicItemEvent.jnew_1 (l_source)
  (let ((this (make-instance 'MyGraphicItemEvent)))
    (MyGraphicItemEvent.jinit_1 this l_source)
    this))

(defun MyGraphicItemEvent.jinit_1 (this l_source)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "EventObject" 1 this l_source) nil)))
  this)

    
(unless (fboundp 'jm_getSource_0) (cl-defgeneric jm_getSource_0 (this)))
(cl-defmethod jm_getSource_0 ((this MyGraphicItemEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote EventObject) (function jm_getSource_0) this)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this MyGraphicItemEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote EventObject) (function jm_toString_0) this)))))

    
(unless (fboundp 'jm_getCommand_0) (cl-defgeneric jm_getCommand_0 (this)))
(cl-defmethod jm_getCommand_0 ((this MyGraphicItemEvent))
  (let (l_myEventSource)
    (cl-block jreturn
        (setf l_myEventSource (jm_getSource_0 this))
        (cl-return-from jreturn (jm_getCommand_0 l_myEventSource)))))

    
(unless (fboundp 'jm_getTreeNode_0) (cl-defgeneric jm_getTreeNode_0 (this)))
(cl-defmethod jm_getTreeNode_0 ((this MyGraphicItemEvent))
  (let (l_myEventSource)
    (cl-block jreturn
        (setf l_myEventSource (jm_getSource_0 this))
        (cl-return-from jreturn (jm_getTreeNode_0 l_myEventSource)))))

    
(unless (fboundp 'jm_getAngle_0) (cl-defgeneric jm_getAngle_0 (this)))
(cl-defmethod jm_getAngle_0 ((this MyGraphicItemEvent))
  (let (l_myEventSource)
    (cl-block jreturn
        (setf l_myEventSource (jm_getSource_0 this))
        (cl-return-from jreturn (jm_getAngle_0 l_myEventSource)))))
(JR.inheritStatics "MyGraphicItemEvent" "EventObject")


(JR.classPackage "MyGraphicItemEvent" "org.allbinary.graphics.j2me.workarea.tools.event")

