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
;;;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(defclass ImageTypes (JObject)
  ((f_vector :initform nil)))

    
(defun ImageTypes.jnew_0 ()
  (let ((this (make-instance 'ImageTypes)))
    (ImageTypes.jinit_0 this)
    this))

(defun ImageTypes.jinit_0 (this)
    (setf (slot-value this 'f_vector) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ImageTypes.jnew_1 (l_node)
  (let ((this (make-instance 'ImageTypes)))
    (ImageTypes.jinit_1 this l_node)
    this))

(defun ImageTypes.jinit_1 (this l_node)
    (setf (slot-value this 'f_vector) (BasicArrayListD.jnew_0))
  (let (l_nodeList l_childNode l_nextImageTypeString l_index)
    (cl-block jreturn
        (setf l_nodeList (jm_getChildNodes_0 l_node))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                (cl-block jcontinue
            (setf l_childNode (jm_item_1 l_nodeList l_index))
            (if (= (jm_compareTo_1 (jm_getNodeName_0 l_childNode) (ImageActionScriptOutputData.jstatic_TYPE)) 0)
                (progn
                (setf l_nextImageTypeString (DomNodeHelper.jm_getTextNodeValue_1 l_childNode))
                (jm_add_1 (jm_getVector_0 this) (InputImageType.jm_getInstance_1 l_nextImageTypeString)))
                (progn
                (JR.throw (JR.newException "Exception" "ImageTypes Unknown Node")))))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(defun ImageTypes.jm_valueOf_1 (l_anyType)
  (let (l_imageTypes l_imageType l_index)
    (cl-block jreturn
        (setf l_imageTypes (ImageTypes.jnew_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_anyType))
                (cl-block jcontinue
            (setf l_imageType (InputImageType.jm_getInstance_1 (aref l_anyType l_index)))
            (jm_add_1 (jm_getVector_0 l_imageTypes) l_imageType))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_imageTypes))))

    
(unless (fboundp 'jm_getVector_0) (cl-defgeneric jm_getVector_0 (this)))
(cl-defmethod jm_getVector_0 ((this ImageTypes))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_vector)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this ImageTypes) l_document)
  (let (l_newNode l_size l_imageType l_index)
    (cl-block jreturn
        (setf l_newNode (jm_createElement_1 l_document (ImageActionScriptOutputData.jstatic_TYPES)))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_vector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_imageType (jm_get_1 (JR.lexicalField this 'f_vector) l_index))
            (jm_appendChild_1 l_newNode (ModDomHelper.jm_createTextNode_3 l_document (ImageActionScriptOutputData.jstatic_TYPE) (jm_getName_0 l_imageType))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_newNode))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ImageTypes))
  (let (l_stringBuffer l_size l_imageType l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "ImageTypes: ")
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_vector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_imageType (jm_get_1 (JR.lexicalField this 'f_vector) l_index))
            (jm_append_1 l_stringBuffer (jm_getName_0 l_imageType))
            (if (< l_index (JR.i32 (- l_size 1)))
                (progn
                (jm_append_1 l_stringBuffer ", "))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "ImageTypes" "org.allbinary.input.automation.module.actions.script.condition.processors.output")

