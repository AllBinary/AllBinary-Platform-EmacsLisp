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
;;;; package org.allbinary.input.media.image

(defclass InputImageType (JObject)
  ((f_name :initform nil)
   (f_index :initform 0)))

(defvar InputImageType.jcell_hashMap :jnone)
(defun InputImageType.jstatic_hashMap ()
  (when (eq InputImageType.jcell_hashMap :jnone) (setq InputImageType.jcell_hashMap nil) (setq InputImageType.jcell_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0))))
  InputImageType.jcell_hashMap)
(defun InputImageType.jset_hashMap (value) (setq InputImageType.jcell_hashMap value))
(gv-define-simple-setter InputImageType.jstatic_hashMap InputImageType.jset_hashMap)

(defvar InputImageType.jcell_TYPE_VECTOR :jnone)
(defun InputImageType.jstatic_TYPE_VECTOR ()
  (when (eq InputImageType.jcell_TYPE_VECTOR :jnone) (setq InputImageType.jcell_TYPE_VECTOR nil) (setq InputImageType.jcell_TYPE_VECTOR (BasicArrayListD.jnew_0)))
  InputImageType.jcell_TYPE_VECTOR)
(defun InputImageType.jset_TYPE_VECTOR (value) (setq InputImageType.jcell_TYPE_VECTOR value))
(gv-define-simple-setter InputImageType.jstatic_TYPE_VECTOR InputImageType.jset_TYPE_VECTOR)

(defvar InputImageType.jcell_CAPTURE :jnone)
(defun InputImageType.jstatic_CAPTURE ()
  (when (eq InputImageType.jcell_CAPTURE :jnone) (setq InputImageType.jcell_CAPTURE nil) (setq InputImageType.jcell_CAPTURE (InputImageType.jnew_2 "Capture" 0)))
  InputImageType.jcell_CAPTURE)
(defun InputImageType.jset_CAPTURE (value) (setq InputImageType.jcell_CAPTURE value))
(gv-define-simple-setter InputImageType.jstatic_CAPTURE InputImageType.jset_CAPTURE)

(defvar InputImageType.jcell_COMPARISON :jnone)
(defun InputImageType.jstatic_COMPARISON ()
  (when (eq InputImageType.jcell_COMPARISON :jnone) (setq InputImageType.jcell_COMPARISON nil) (setq InputImageType.jcell_COMPARISON (InputImageType.jnew_2 "Comparison" 1)))
  InputImageType.jcell_COMPARISON)
(defun InputImageType.jset_COMPARISON (value) (setq InputImageType.jcell_COMPARISON value))
(gv-define-simple-setter InputImageType.jstatic_COMPARISON InputImageType.jset_COMPARISON)

(defvar InputImageType.jcell_MOTION :jnone)
(defun InputImageType.jstatic_MOTION ()
  (when (eq InputImageType.jcell_MOTION :jnone) (setq InputImageType.jcell_MOTION nil) (setq InputImageType.jcell_MOTION (InputImageType.jnew_2 "Motion" 2)))
  InputImageType.jcell_MOTION)
(defun InputImageType.jset_MOTION (value) (setq InputImageType.jcell_MOTION value))
(gv-define-simple-setter InputImageType.jstatic_MOTION InputImageType.jset_MOTION)

    
(defun InputImageType.jnew_2 (l_name l_index)
  (let ((this (make-instance 'InputImageType)))
    (InputImageType.jinit_2 this l_name l_index)
    this))

(defun InputImageType.jinit_2 (this l_name l_index)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_index) l_index)
        (jm_add_1 (InputImageType.jstatic_TYPE_VECTOR) this)
        (jm_put_2 (InputImageType.jstatic_hashMap) (jm_getName_0 this) this)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this InputImageType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat "ImageType: " (jm_getName_0 this))))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this InputImageType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(defun InputImageType.jm_getInstance_1 (l_imageTypeString)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (InputImageType.jstatic_hashMap) l_imageTypeString)))))

    
(defun InputImageType.jm_getAllAsVector_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputImageType.jstatic_TYPE_VECTOR)))))

    
(unless (fboundp 'jm_getIndex_0) (cl-defgeneric jm_getIndex_0 (this)))
(cl-defmethod jm_getIndex_0 ((this InputImageType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_index)))))


(JR.classPackage "InputImageType" "org.allbinary.input.media.image")

