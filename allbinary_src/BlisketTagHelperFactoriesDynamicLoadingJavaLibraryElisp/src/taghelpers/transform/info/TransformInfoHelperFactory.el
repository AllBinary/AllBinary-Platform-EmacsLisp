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

(defclass TransformInfoHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote TransformInfoHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar TransformInfoHelperFactory.jcell_CLASSNAME :jnone)
(defun TransformInfoHelperFactory.jstatic_CLASSNAME ()
  (when (eq TransformInfoHelperFactory.jcell_CLASSNAME :jnone) (setq TransformInfoHelperFactory.jcell_CLASSNAME nil) (setq TransformInfoHelperFactory.jcell_CLASSNAME "taghelpers.transform.info.TransformInfoHelper"))
  TransformInfoHelperFactory.jcell_CLASSNAME)
(defun TransformInfoHelperFactory.jset_CLASSNAME (value) (setq TransformInfoHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter TransformInfoHelperFactory.jstatic_CLASSNAME TransformInfoHelperFactory.jset_CLASSNAME)

(defvar TransformInfoHelperFactory.jcell_FACTORYNAME :jnone)
(defun TransformInfoHelperFactory.jstatic_FACTORYNAME ()
  (when (eq TransformInfoHelperFactory.jcell_FACTORYNAME :jnone) (setq TransformInfoHelperFactory.jcell_FACTORYNAME nil) (setq TransformInfoHelperFactory.jcell_FACTORYNAME "TransformInfoHelperFactory"))
  TransformInfoHelperFactory.jcell_FACTORYNAME)
(defun TransformInfoHelperFactory.jset_FACTORYNAME (value) (setq TransformInfoHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter TransformInfoHelperFactory.jstatic_FACTORYNAME TransformInfoHelperFactory.jset_FACTORYNAME)

    
(defun TransformInfoHelperFactory.jnew_0 ()
  (let ((this (make-instance 'TransformInfoHelperFactory)))
    (TransformInfoHelperFactory.jinit_0 this)
    this))

(defun TransformInfoHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this TransformInfoHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (TransformInfoHelperFactory.jstatic_FACTORYNAME) (TransformInfoHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "TransformInfoHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "TransformInfoHelperFactory" "taghelpers.transform.info")

