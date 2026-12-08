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
;;;; package org.allbinary.graphics.j2me.workarea.canvas.event

(defclass MyCanvasEventListener (JObject)
  ())

(defun MyCanvasEventListener.jnew_0 ()
  (let ((this (make-instance 'MyCanvasEventListener)))
    (MyCanvasEventListener.jinit_0 this)
    this))

(defun MyCanvasEventListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this MyCanvasEventListener) l_evt)
  (JR.throw (JR.newException "AbstractMethodError" "delete")))

    
(unless (fboundp 'jm_duplicate_1) (cl-defgeneric jm_duplicate_1 (this p1)))
(cl-defmethod jm_duplicate_1 ((this MyCanvasEventListener) l_evt)
  (JR.throw (JR.newException "AbstractMethodError" "duplicate")))

    
(unless (fboundp 'jm_select_1) (cl-defgeneric jm_select_1 (this p1)))
(cl-defmethod jm_select_1 ((this MyCanvasEventListener) l_evt)
  (JR.throw (JR.newException "AbstractMethodError" "select")))

    
(unless (fboundp 'jm_rotate_1) (cl-defgeneric jm_rotate_1 (this p1)))
(cl-defmethod jm_rotate_1 ((this MyCanvasEventListener) l_evt)
  (JR.throw (JR.newException "AbstractMethodError" "rotate")))

    
(unless (fboundp 'jm_explode_1) (cl-defgeneric jm_explode_1 (this p1)))
(cl-defmethod jm_explode_1 ((this MyCanvasEventListener) l_evt)
  (JR.throw (JR.newException "AbstractMethodError" "explode")))

    
(unless (fboundp 'jm_autoExplode_1) (cl-defgeneric jm_autoExplode_1 (this p1)))
(cl-defmethod jm_autoExplode_1 ((this MyCanvasEventListener) l_evt)
  (JR.throw (JR.newException "AbstractMethodError" "autoExplode")))

    
(unless (fboundp 'jm_center_1) (cl-defgeneric jm_center_1 (this p1)))
(cl-defmethod jm_center_1 ((this MyCanvasEventListener) l_evt)
  (JR.throw (JR.newException "AbstractMethodError" "center")))


(JR.classPackage "MyCanvasEventListener" "org.allbinary.graphics.j2me.workarea.canvas.event")

