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

(defclass PointFactory (JObject)
  ((f_ZERO_ZERO :initform nil)))

(defvar PointFactory.jcell_instance :jnone)
(defun PointFactory.jstatic_instance ()
  (when (eq PointFactory.jcell_instance :jnone) (setq PointFactory.jcell_instance nil) (setq PointFactory.jcell_instance (PointFactory.jnew_0)))
  PointFactory.jcell_instance)
(defun PointFactory.jset_instance (value) (setq PointFactory.jcell_instance value))
(gv-define-simple-setter PointFactory.jstatic_instance PointFactory.jset_instance)

    
(defun PointFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PointFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this PointFactory))
  (let ()
    (cl-block jreturn nil)))

    
(defun PointFactory.jnew_0 ()
  (let ((this (make-instance 'PointFactory)))
    (PointFactory.jinit_0 this)
    this))

(defun PointFactory.jinit_0 (this)
    (setf (slot-value this 'f_ZERO_ZERO) (jm_createXYZ_3 this 0 0 0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_createXY_2) (cl-defgeneric jm_createXY_2 (this p1 p2)))
(cl-defmethod jm_createXY_2 ((this PointFactory) l_x l_y)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GPoint.jnew_3 l_x l_y 0)))))

    
(unless (fboundp 'jm_createXYZ_3) (cl-defgeneric jm_createXYZ_3 (this p1 p2 p3)))
(cl-defmethod jm_createXYZ_3 ((this PointFactory) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GPoint.jnew_3 l_x l_y l_z)))))


(JR.classPackage "PointFactory" "org.allbinary.graphics")

