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
;;;; package org.allbinary.data.tree.dom

(defclass FileDomDataModel (JObject)
  ((f_file :initform nil)))

(JR.registerInterfaces (quote FileDomDataModel) (quote (DomNodeInterface )))

    
(defun FileDomDataModel.jnew_1 (l_file)
  (let ((this (make-instance 'FileDomDataModel)))
    (FileDomDataModel.jinit_1 this l_file)
    this))

(defun FileDomDataModel.jinit_1 (this l_file)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_file) l_file)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this FileDomDataModel) l_document)
  (let (l_tableMappingInterface l_hashMap)
    (cl-block jreturn
        (setf l_tableMappingInterface (FileTableMapping.jnew_1 (JR.lexicalField this 'f_file)))
        (setf l_hashMap (jm_toHashMap_0 l_tableMappingInterface))
        (cl-return-from jreturn (ModDomHelper.jm_createNodeWithValueNodes_3 l_document "file" l_hashMap)))))
(JR.inheritStatics "FileDomDataModel" "DomNodeInterface")


(JR.classPackage "FileDomDataModel" "org.allbinary.data.tree.dom")

