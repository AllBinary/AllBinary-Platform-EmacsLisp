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

(defclass MyGraphicItemEventSource (JObject)
  ((f_command :initform nil)
   (f_treeNode :initform nil)
   (f_angle :initform 0.0)))

    
(defun MyGraphicItemEventSource.jnew_2 (l_command l_treeNode)
  (let ((this (make-instance 'MyGraphicItemEventSource)))
    (MyGraphicItemEventSource.jinit_2 this l_command l_treeNode)
    this))

(defun MyGraphicItemEventSource.jinit_2 (this l_command l_treeNode)
    
    
    (setf (slot-value this 'f_angle) 0.0)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_command) l_command)
        (setf (JR.lexicalField this 'f_treeNode) l_treeNode)))
  this)

    
(defun MyGraphicItemEventSource.jnew_3 (l_command l_angle l_treeNode)
  (let ((this (make-instance 'MyGraphicItemEventSource)))
    (MyGraphicItemEventSource.jinit_3 this l_command l_angle l_treeNode)
    this))

(defun MyGraphicItemEventSource.jinit_3 (this l_command l_angle l_treeNode)
    
    
    (setf (slot-value this 'f_angle) 0.0)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_command) l_command)
        (setf (JR.lexicalField this 'f_treeNode) l_treeNode)
        (jm_setAngle_1 this l_angle)))
  this)

    
(unless (fboundp 'jm_getCommand_0) (cl-defgeneric jm_getCommand_0 (this)))
(cl-defmethod jm_getCommand_0 ((this MyGraphicItemEventSource))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_command)))))

    
(unless (fboundp 'jm_getTreeNode_0) (cl-defgeneric jm_getTreeNode_0 (this)))
(cl-defmethod jm_getTreeNode_0 ((this MyGraphicItemEventSource))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_treeNode)))))

    
(unless (fboundp 'jm_getAngle_0) (cl-defgeneric jm_getAngle_0 (this)))
(cl-defmethod jm_getAngle_0 ((this MyGraphicItemEventSource))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angle)))))

    
(unless (fboundp 'jm_setAngle_1) (cl-defgeneric jm_setAngle_1 (this p1)))
(cl-defmethod jm_setAngle_1 ((this MyGraphicItemEventSource) l_angle)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_angle) l_angle))))


(JR.classPackage "MyGraphicItemEventSource" "org.allbinary.graphics.j2me.workarea.tools.event")

