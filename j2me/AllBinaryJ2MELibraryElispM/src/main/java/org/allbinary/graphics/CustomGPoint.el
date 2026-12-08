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
;;;; package org.allbinary.graphics

(defclass CustomGPoint (GPoint)
  ((f_cx :initform 0)
   (f_cy :initform 0)
   (f_cz :initform 0)))

(defvar CustomGPoint.jcell_NULL_CUSTOM_POINT :jnone)
(defun CustomGPoint.jstatic_NULL_CUSTOM_POINT ()
  (when (eq CustomGPoint.jcell_NULL_CUSTOM_POINT :jnone) (setq CustomGPoint.jcell_NULL_CUSTOM_POINT nil) (setq CustomGPoint.jcell_NULL_CUSTOM_POINT (CustomGPoint.jnew_3 0 0 0)))
  CustomGPoint.jcell_NULL_CUSTOM_POINT)
(defun CustomGPoint.jset_NULL_CUSTOM_POINT (value) (setq CustomGPoint.jcell_NULL_CUSTOM_POINT value))
(gv-define-simple-setter CustomGPoint.jstatic_NULL_CUSTOM_POINT CustomGPoint.jset_NULL_CUSTOM_POINT)

    
(defun CustomGPoint.jm_getInstance_1 (l_point)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CustomGPoint.jnew_3 (jm_getX_0 l_point) (jm_getY_0 l_point) (jm_getZ_0 l_point))))))

    
(defun CustomGPoint.jm_getInstance3_2 (l_x l_y)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CustomGPoint.jnew_3 l_x l_y 3)))))

    
(defun CustomGPoint.jnew_3 (l_x l_y l_z)
  (let ((this (make-instance 'CustomGPoint)))
    (CustomGPoint.jinit_3 this l_x l_y l_z)
    this))

(defun CustomGPoint.jinit_3 (this l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GPoint" 3 this l_x l_y l_z)
    
    
     nil)))
  this)

    
(unless (fboundp 'jm_setX_1) (cl-defgeneric jm_setX_1 (this p1)))
(cl-defmethod jm_setX_1 ((this CustomGPoint) l_x)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cx) l_x))))

    
(unless (fboundp 'jm_getX_0) (cl-defgeneric jm_getX_0 (this)))
(cl-defmethod jm_getX_0 ((this CustomGPoint))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cx)))))

    
(unless (fboundp 'jm_setY_1) (cl-defgeneric jm_setY_1 (this p1)))
(cl-defmethod jm_setY_1 ((this CustomGPoint) l_y)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cy) l_y))))

    
(unless (fboundp 'jm_getY_0) (cl-defgeneric jm_getY_0 (this)))
(cl-defmethod jm_getY_0 ((this CustomGPoint))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cy)))))

    
(unless (fboundp 'jm_setZ_1) (cl-defgeneric jm_setZ_1 (this p1)))
(cl-defmethod jm_setZ_1 ((this CustomGPoint) l_z)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cz) l_z))))

    
(unless (fboundp 'jm_getZ_0) (cl-defgeneric jm_getZ_0 (this)))
(cl-defmethod jm_getZ_0 ((this CustomGPoint))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cz)))))
(JR.inheritStatics "CustomGPoint" "GPoint")


(JR.classPackage "CustomGPoint" "org.allbinary.graphics")

