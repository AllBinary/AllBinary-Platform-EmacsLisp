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
;;;; package org.allbinary.business.category

(defclass CategoryData (JObject)
  ((f_PARENT :initform nil)
   (f_NAME :initform nil)
   (f_PATH :initform nil)
   (f_LABEL :initform nil)
   (f_VIEW :initform nil)
   (f_LEVEL :initform nil)
   (f_REQUEST :initform nil)
   (f_ROOTCATEGORY :initform nil)
   (f_UNCRYPTED_EXTENSION :initform nil)
   (f_ENCRYPTED_EXTENSION :initform nil)))

(defvar CategoryData.jcell_instance :jnone)
(defun CategoryData.jstatic_instance ()
  (when (eq CategoryData.jcell_instance :jnone) (setq CategoryData.jcell_instance nil) (setq CategoryData.jcell_instance (CategoryData.jnew_0)))
  CategoryData.jcell_instance)
(defun CategoryData.jset_instance (value) (setq CategoryData.jcell_instance value))
(gv-define-simple-setter CategoryData.jstatic_instance CategoryData.jset_instance)

    
(defun CategoryData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CategoryData.jstatic_instance)))))

    
(defun CategoryData.jnew_0 ()
  (let ((this (make-instance 'CategoryData)))
    (CategoryData.jinit_0 this)
    this))

(defun CategoryData.jinit_0 (this)
    (setf (slot-value this 'f_PARENT) "CATEGORY_PARENT")
    (setf (slot-value this 'f_NAME) "CATEGORY_NAME")
    (setf (slot-value this 'f_PATH) "CATEGORY_PATH")
    (setf (slot-value this 'f_LABEL) "CATEGORY_LABEL")
    (setf (slot-value this 'f_VIEW) "CATEGORY_VIEW_CATEGORY")
    (setf (slot-value this 'f_LEVEL) "CATEGORY_LEVEL")
    (setf (slot-value this 'f_REQUEST) "request")
    (setf (slot-value this 'f_ROOTCATEGORY) "Category")
    (setf (slot-value this 'f_UNCRYPTED_EXTENSION) (slot-value (CommonDataFileStrings.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION))
    (setf (slot-value this 'f_ENCRYPTED_EXTENSION) (slot-value (CommonDataFileStrings.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION))
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "CategoryData" "org.allbinary.business.category")

