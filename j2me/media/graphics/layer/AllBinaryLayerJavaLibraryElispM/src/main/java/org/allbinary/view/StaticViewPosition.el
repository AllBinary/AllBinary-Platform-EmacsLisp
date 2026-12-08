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
;;;; package org.allbinary.view

(defclass StaticViewPosition (ViewPosition)
  ())

    
(defun StaticViewPosition.jnew_3 (l_x l_y l_z)
  (let ((this (make-instance 'StaticViewPosition)))
    (StaticViewPosition.jinit_3 this l_x l_y l_z)
    this))

(defun StaticViewPosition.jinit_3 (this l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ViewPosition" 3 this l_x l_y l_z) nil)))
  this)

    
(unless (fboundp 'jm_getX_0) (cl-defgeneric jm_getX_0 (this)))
(cl-defmethod jm_getX_0 ((this StaticViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRawX_0 this)))))

    
(unless (fboundp 'jm_getY_0) (cl-defgeneric jm_getY_0 (this)))
(cl-defmethod jm_getY_0 ((this StaticViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRawY_0 this)))))

    
(unless (fboundp 'jm_getZ_0) (cl-defgeneric jm_getZ_0 (this)))
(cl-defmethod jm_getZ_0 ((this StaticViewPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRawZ_0 this)))))
(JR.inheritStatics "StaticViewPosition" "ViewPosition")


(JR.classPackage "StaticViewPosition" "org.allbinary.view")

