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
;;;; package taghelpers.transform.info

(defclass TransformInfoRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote TransformInfoRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar TransformInfoRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun TransformInfoRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq TransformInfoRequestHelperFactory.jcell_CLASSNAME :jnone) (setq TransformInfoRequestHelperFactory.jcell_CLASSNAME nil) (setq TransformInfoRequestHelperFactory.jcell_CLASSNAME "taghelpers.transform.info.TransformInfoRequestHelper"))
  TransformInfoRequestHelperFactory.jcell_CLASSNAME)
(defun TransformInfoRequestHelperFactory.jset_CLASSNAME (value) (setq TransformInfoRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter TransformInfoRequestHelperFactory.jstatic_CLASSNAME TransformInfoRequestHelperFactory.jset_CLASSNAME)

(defvar TransformInfoRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun TransformInfoRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq TransformInfoRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq TransformInfoRequestHelperFactory.jcell_FACTORYNAME nil) (setq TransformInfoRequestHelperFactory.jcell_FACTORYNAME "TransformInfoRequestHelperFactory"))
  TransformInfoRequestHelperFactory.jcell_FACTORYNAME)
(defun TransformInfoRequestHelperFactory.jset_FACTORYNAME (value) (setq TransformInfoRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter TransformInfoRequestHelperFactory.jstatic_FACTORYNAME TransformInfoRequestHelperFactory.jset_FACTORYNAME)

    
(defun TransformInfoRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'TransformInfoRequestHelperFactory)))
    (TransformInfoRequestHelperFactory.jinit_0 this)
    this))

(defun TransformInfoRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this TransformInfoRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (TransformInfoRequestHelperFactory.jstatic_FACTORYNAME) (TransformInfoRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "TransformInfoRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "TransformInfoRequestHelperFactory" "taghelpers.transform.info")

