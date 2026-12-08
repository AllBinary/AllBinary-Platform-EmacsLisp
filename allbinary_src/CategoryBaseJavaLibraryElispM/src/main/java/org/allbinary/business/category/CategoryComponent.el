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

(defclass CategoryComponent (CategoryView)
  ((f_NO_TYPE :initform 0)))

(JR.registerInterfaces (quote CategoryComponent) (quote (TransformInterface )))

    
(defun CategoryComponent.jnew_1 (l_categoryInterface)
  (let ((this (make-instance 'CategoryComponent)))
    (CategoryComponent.jinit_1 this l_categoryInterface)
    this))

(defun CategoryComponent.jinit_1 (this l_categoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CategoryView" 1 this l_categoryInterface)
    (setf (slot-value this 'f_NO_TYPE) 0) nil)))
  this)

    
(unless (fboundp 'jm_getTypeId_0) (cl-defgeneric jm_getTypeId_0 (this)))
(cl-defmethod jm_getTypeId_0 ((this CategoryComponent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_NO_TYPE)))))

    
(unless (fboundp 'jm_getTransformDocumentInterface_0) (cl-defgeneric jm_getTransformDocumentInterface_0 (this)))
(cl-defmethod jm_getTransformDocumentInterface_0 ((this CategoryComponent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this CategoryComponent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setTransformDocumentInterface_1) (cl-defgeneric jm_setTransformDocumentInterface_1 (this p1)))
(cl-defmethod jm_setTransformDocumentInterface_1 ((this CategoryComponent) l_viewDocumentInterface)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this CategoryComponent))
  (let (l_document)
    (cl-block jreturn
        (setf l_document (DomDocumentHelper.jm_create_0))
        (jm_appendChild_1 l_document (jm_toXmlNode_1 (CategoryView.jnew_1 (jm_getCategoryInterface_0 this)) l_document))
        (cl-return-from jreturn l_document))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this CategoryComponent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "CategoryComponent" "CategoryView")
(JR.inheritStatics "CategoryComponent" "TransformInterface")


(JR.classPackage "CategoryComponent" "org.allbinary.business.category")

