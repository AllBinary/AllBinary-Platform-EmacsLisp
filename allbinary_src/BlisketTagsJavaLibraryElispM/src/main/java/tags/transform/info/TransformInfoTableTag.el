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
;;;; package tags.transform.info

(defclass TransformInfoTableTag (TableTag)
  ())

    
(defun TransformInfoTableTag.jnew_0 ()
  (let ((this (make-instance 'TransformInfoTableTag)))
    (TransformInfoTableTag.jinit_0 this)
    this))

(defun TransformInfoTableTag.jinit_0 (this)
  (JR.superInit "TableTag" 0 this)
  (let ()
    (cl-block jreturn
        (jm_setTagHelperFactory_1 this (TransformInfoHelperFactory.jnew_0))))
  this)
(JR.inheritStatics "TransformInfoTableTag" "TableTag")


(JR.classPackage "TransformInfoTableTag" "tags.transform.info")

