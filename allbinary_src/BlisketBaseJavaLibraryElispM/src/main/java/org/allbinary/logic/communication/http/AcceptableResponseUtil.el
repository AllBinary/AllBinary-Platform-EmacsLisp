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
;;;; package org.allbinary.logic.communication.http

(defclass AcceptableResponseUtil (JObject)
  ((f_candidateVector :initform nil)
   (f_tagNameVector :initform nil)))

(defvar AcceptableResponseUtil.jclinit_state nil)
(defun AcceptableResponseUtil.jclinit ()
  (unless AcceptableResponseUtil.jclinit_state
    (setf AcceptableResponseUtil.jclinit_state t)
    (AcceptableResponseUtil.jinitializer))
  nil)

(defvar AcceptableResponseUtil.jcell_instance :jnone)
(defun AcceptableResponseUtil.jstatic_instance ()
  (AcceptableResponseUtil.jclinit)
  (when (eq AcceptableResponseUtil.jcell_instance :jnone) (setq AcceptableResponseUtil.jcell_instance nil) (setq AcceptableResponseUtil.jcell_instance (AcceptableResponseUtil.jnew_0)))
  AcceptableResponseUtil.jcell_instance)
(defun AcceptableResponseUtil.jset_instance (value)
  (AcceptableResponseUtil.jclinit) (setq AcceptableResponseUtil.jcell_instance value))
(gv-define-simple-setter AcceptableResponseUtil.jstatic_instance AcceptableResponseUtil.jset_instance)

(defun AcceptableResponseUtil.jnew_0 ()
  (AcceptableResponseUtil.jclinit)
  (let ((this (make-instance 'AcceptableResponseUtil)))
    (AcceptableResponseUtil.jinit_0 this)
    this))

(defun AcceptableResponseUtil.jinit_0 (this)
    (setf (slot-value this 'f_candidateVector) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_tagNameVector) (BasicArrayListD.jnew_0))
  this)

    
(defun AcceptableResponseUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AcceptableResponseUtil.jstatic_instance)))))

    
(defun AcceptableResponseUtil.jinitializer ()
  (let ()
    (cl-block jreturn
        (jm_hashCode_1 (TsUtil.jm_getInstance_0) (slot-value (AcceptableResponseFactory.jm_getInstance_0) 'f_HTML)))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this AcceptableResponseUtil) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_candidateVector) l_index)))))

    
(unless (fboundp 'jm_getTagName_1) (cl-defgeneric jm_getTagName_1 (this p1)))
(cl-defmethod jm_getTagName_1 ((this AcceptableResponseUtil) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_tagNameVector) l_index)))))

    
(unless (fboundp 'jm_size_0) (cl-defgeneric jm_size_0 (this)))
(cl-defmethod jm_size_0 ((this AcceptableResponseUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_candidateVector))))))


(JR.classPackage "AcceptableResponseUtil" "org.allbinary.logic.communication.http")

