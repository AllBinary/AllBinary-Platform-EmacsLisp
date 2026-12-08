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

(defclass MyGraphicItemEventListener (JObject)
  ())

(defun MyGraphicItemEventListener.jnew_0 ()
  (let ((this (make-instance 'MyGraphicItemEventListener)))
    (MyGraphicItemEventListener.jinit_0 this)
    this))

(defun MyGraphicItemEventListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this MyGraphicItemEventListener) l_evt)
  (JR.throw (JR.newException "AbstractMethodError" "delete")))

    
(unless (fboundp 'jm_duplicate_1) (cl-defgeneric jm_duplicate_1 (this p1)))
(cl-defmethod jm_duplicate_1 ((this MyGraphicItemEventListener) l_evt)
  (JR.throw (JR.newException "AbstractMethodError" "duplicate")))

    
(unless (fboundp 'jm_rotate_1) (cl-defgeneric jm_rotate_1 (this p1)))
(cl-defmethod jm_rotate_1 ((this MyGraphicItemEventListener) l_evt)
  (JR.throw (JR.newException "AbstractMethodError" "rotate")))

    
(unless (fboundp 'jm_highlight_1) (cl-defgeneric jm_highlight_1 (this p1)))
(cl-defmethod jm_highlight_1 ((this MyGraphicItemEventListener) l_evt)
  (JR.throw (JR.newException "AbstractMethodError" "highlight")))

    
(unless (fboundp 'jm_deselect_1) (cl-defgeneric jm_deselect_1 (this p1)))
(cl-defmethod jm_deselect_1 ((this MyGraphicItemEventListener) l_evt)
  (JR.throw (JR.newException "AbstractMethodError" "deselect")))


(JR.classPackage "MyGraphicItemEventListener" "org.allbinary.graphics.j2me.workarea.tools.event")

