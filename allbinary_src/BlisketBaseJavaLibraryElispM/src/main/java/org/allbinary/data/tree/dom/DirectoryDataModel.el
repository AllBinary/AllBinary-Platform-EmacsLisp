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

(defclass DirectoryDataModel (JObject)
  ((f_fileBasicArrayList :initform nil)
   (f_transformDocumentInterface :initform nil)
   (f_NO_TYPE :initform 0)))

(JR.registerInterfaces (quote DirectoryDataModel) (quote (DomNodeInterface TransformInterface )))

    
(defun DirectoryDataModel.jnew_1 (l_file)
  (let ((this (make-instance 'DirectoryDataModel)))
    (DirectoryDataModel.jinit_1 this l_file)
    this))

(defun DirectoryDataModel.jinit_1 (this l_file)
    
    
    (setf (slot-value this 'f_NO_TYPE) 0)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_fileBasicArrayList) (jm_search_1 (Directory.jm_getInstance_0) l_file))
        (setf (JR.lexicalField this 'f_transformDocumentInterface) (TransformDocumentFactory.jm_getInstance_0))))
  this)

    
(unless (fboundp 'jm_getTypeId_0) (cl-defgeneric jm_getTypeId_0 (this)))
(cl-defmethod jm_getTypeId_0 ((this DirectoryDataModel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_NO_TYPE)))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this DirectoryDataModel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setTransformDocumentInterface_1) (cl-defgeneric jm_setTransformDocumentInterface_1 (this p1)))
(cl-defmethod jm_setTransformDocumentInterface_1 ((this DirectoryDataModel) l_transformDocumentInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transformDocumentInterface) l_transformDocumentInterface))))

    
(unless (fboundp 'jm_getTransformDocumentInterface_0) (cl-defgeneric jm_getTransformDocumentInterface_0 (this)))
(cl-defmethod jm_getTransformDocumentInterface_0 ((this DirectoryDataModel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_transformDocumentInterface)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this DirectoryDataModel) l_document)
  (let (l_dirNode l_size l_nextFile l_fileNode l_index)
    (cl-block jreturn
        (setf l_dirNode (jm_createElement_1 l_document "dir"))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_fileBasicArrayList)))
        (setf l_nextFile nil)
        (setf l_fileNode nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextFile (jm_get_1 (JR.lexicalField this 'f_fileBasicArrayList) l_index))
            (setf l_fileNode (jm_toXmlNode_1 (FileDomDataModel.jnew_1 l_nextFile) l_document))
            (jm_appendChild_1 l_dirNode l_fileNode))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_dirNode))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this DirectoryDataModel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getDoc_0 (jm_getTransformDocumentInterface_0 this))))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this DirectoryDataModel))
  (let (l_node)
    (cl-block jreturn
        (setf l_node (jm_toXmlNode_1 this (jm_getDoc_0 (jm_getTransformDocumentInterface_0 this))))
        (jm_appendChild_1 (jm_getBaseNode_0 (jm_getTransformDocumentInterface_0 this)) l_node)
        (cl-return-from jreturn (XmlDocumentHelper.jm_toString_1 (jm_getDoc_0 (jm_getTransformDocumentInterface_0 this)))))))
(JR.inheritStatics "DirectoryDataModel" "DomNodeInterface")
(JR.inheritStatics "DirectoryDataModel" "TransformInterface")


(JR.classPackage "DirectoryDataModel" "org.allbinary.data.tree.dom")

