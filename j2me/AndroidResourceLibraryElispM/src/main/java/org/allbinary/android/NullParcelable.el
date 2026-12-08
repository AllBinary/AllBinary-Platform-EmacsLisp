;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.android

(defclass NullParcelable (JObject)
  ())

(JR.registerInterfaces (quote NullParcelable) (quote (Parcelable )))

(defvar NullParcelable.jcell_NULL_PARCELABLE :jnone)
(defun NullParcelable.jstatic_NULL_PARCELABLE ()
  (when (eq NullParcelable.jcell_NULL_PARCELABLE :jnone) (setq NullParcelable.jcell_NULL_PARCELABLE nil) (setq NullParcelable.jcell_NULL_PARCELABLE (NullParcelable.jnew_0)))
  NullParcelable.jcell_NULL_PARCELABLE)
(defun NullParcelable.jset_NULL_PARCELABLE (value) (setq NullParcelable.jcell_NULL_PARCELABLE value))
(gv-define-simple-setter NullParcelable.jstatic_NULL_PARCELABLE NullParcelable.jset_NULL_PARCELABLE)

(defun NullParcelable.jnew_0 ()
  (let ((this (make-instance 'NullParcelable)))
    (NullParcelable.jinit_0 this)
    this))

(defun NullParcelable.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_describeContents_0) (cl-defgeneric jm_describeContents_0 (this)))
(cl-defmethod jm_describeContents_0 ((this NullParcelable))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_writeToParcel_2) (cl-defgeneric jm_writeToParcel_2 (this p1 p2)))
(cl-defmethod jm_writeToParcel_2 ((this NullParcelable) l_dest l_flags)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullParcelable" "Parcelable")


(JR.classPackage "NullParcelable" "org.allbinary.android")

