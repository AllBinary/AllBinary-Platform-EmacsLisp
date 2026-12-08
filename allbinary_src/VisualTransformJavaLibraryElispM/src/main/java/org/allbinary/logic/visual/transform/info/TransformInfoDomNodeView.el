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

(defclass TransformInfoDomNodeView (TransformInfoDomNode)
  ())

(JR.registerInterfaces (quote TransformInfoDomNodeView) (quote (DomNodeInterface )))

    
(defun TransformInfoDomNodeView.jnew_2 (l_transformInfoInterface l_mapping)
  (let ((this (make-instance 'TransformInfoDomNodeView)))
    (TransformInfoDomNodeView.jinit_2 this l_transformInfoInterface l_mapping)
    this))

(defun TransformInfoDomNodeView.jinit_2 (this l_transformInfoInterface l_mapping)
  (JR.overload (list
    (list (function TransformInfoDomNodeView.jinit_2__1) (list "?" "L:TransformInfoInterface" "S"))
    (list (function TransformInfoDomNodeView.jinit_2__2) (list "?" "S" "S"))) this l_transformInfoInterface l_mapping))

(defun TransformInfoDomNodeView.jinit_2__1 (this l_transformInfoInterface l_mapping)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoDomNode" 2 this l_transformInfoInterface l_mapping) nil)))
  this)

    
(defun TransformInfoDomNodeView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'TransformInfoDomNodeView)))
    (TransformInfoDomNodeView.jinit_1 this l_transformInfoInterface)
    this))

(defun TransformInfoDomNodeView.jinit_1 (this l_transformInfoInterface)
  (JR.overload (list
    (list (function TransformInfoDomNodeView.jinit_1__1) (list "?" "L:TransformInfoInterface"))
    (list (function TransformInfoDomNodeView.jinit_1__2) (list "?" "S"))) this l_transformInfoInterface))

(defun TransformInfoDomNodeView.jinit_1__1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoDomNode" 1 this l_transformInfoInterface) nil)))
  this)

    
(defun TransformInfoDomNodeView.jinit_2__2 (this l_name l_mappedName)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoDomNode" 2 this l_name l_mappedName) nil)))
  this)

    
(defun TransformInfoDomNodeView.jinit_1__2 (this l_name)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoDomNode" 2 this l_name nil) nil)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this TransformInfoDomNodeView) l_document)
  (let (l_transformInfoData l_subViewNode l_viewNameAttr l_componentNodeAttributes l_mappedNameAttr)
    (cl-block jreturn
        (setf l_transformInfoData (TransformInfoData.jm_getInstance_0))
        (setf l_subViewNode (jm_createElement_1 l_document (slot-value l_transformInfoData 'f_NAME)))
        (setf l_viewNameAttr (jm_createAttribute_1 l_document (slot-value l_transformInfoData 'f_NAME)))
        (jm_setValue_1 l_viewNameAttr (jm_getName_0 (jm_getTransformInfoInterface_0 this)))
        (setf l_componentNodeAttributes (jm_getAttributes_0 l_subViewNode))
        (jm_setNamedItem_1 l_componentNodeAttributes l_viewNameAttr)
        (if (not (null (jm_getMappedName_0 this)))
            (progn
            (setf l_mappedNameAttr (jm_createAttribute_1 l_document (slot-value l_transformInfoData 'f_MAPPED)))
            (jm_setValue_1 l_mappedNameAttr (jm_getMappedName_0 this))
            (jm_setNamedItem_1 l_componentNodeAttributes l_mappedNameAttr)))
        (cl-return-from jreturn l_subViewNode))))
(JR.inheritStatics "TransformInfoDomNodeView" "TransformInfoDomNode")
(JR.inheritStatics "TransformInfoDomNodeView" "DomNodeInterface")


(JR.classPackage "TransformInfoDomNodeView" "org.allbinary.logic.visual.transform.info")

