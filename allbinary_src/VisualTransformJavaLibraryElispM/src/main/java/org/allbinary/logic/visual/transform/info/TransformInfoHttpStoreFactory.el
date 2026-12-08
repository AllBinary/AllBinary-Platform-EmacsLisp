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
;;;; package org.allbinary.logic.visual.transform.info

(defclass TransformInfoHttpStoreFactory (JObject)
  ())

(JR.registerInterfaces (quote TransformInfoHttpStoreFactory) (quote (TransformInfoFactoryInterface )))

(defvar TransformInfoHttpStoreFactory.jcell_instance :jnone)
(defun TransformInfoHttpStoreFactory.jstatic_instance ()
  (when (eq TransformInfoHttpStoreFactory.jcell_instance :jnone) (setq TransformInfoHttpStoreFactory.jcell_instance nil) (setq TransformInfoHttpStoreFactory.jcell_instance (TransformInfoHttpStoreFactory.jnew_0)))
  TransformInfoHttpStoreFactory.jcell_instance)
(defun TransformInfoHttpStoreFactory.jset_instance (value) (setq TransformInfoHttpStoreFactory.jcell_instance value))
(gv-define-simple-setter TransformInfoHttpStoreFactory.jstatic_instance TransformInfoHttpStoreFactory.jset_instance)

    
(defun TransformInfoHttpStoreFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformInfoHttpStoreFactory.jstatic_instance)))))

    
(defun TransformInfoHttpStoreFactory.jnew_0 ()
  (let ((this (make-instance 'TransformInfoHttpStoreFactory)))
    (TransformInfoHttpStoreFactory.jinit_0 this)
    this))

(defun TransformInfoHttpStoreFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this TransformInfoHttpStoreFactory) l_databaseHashMap l_propertiesHashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformInfoHttpStore.jnew_3 l_databaseHashMap l_propertiesHashMap l_pageContext)))))
(JR.inheritStatics "TransformInfoHttpStoreFactory" "TransformInfoFactoryInterface")


(JR.classPackage "TransformInfoHttpStoreFactory" "org.allbinary.logic.visual.transform.info")

