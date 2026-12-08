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
;;;; package org.allbinary.input.automation.module.generic.configuration.profile

(defclass GenericProfile (JObject)
  ((f_logUtil :initform nil)
   (f_name :initform nil)
   (f_vector :initform nil)
   (f_genericProfileActions :initform nil)))

    
(defun GenericProfile.jnew_1 (l_node)
  (let ((this (make-instance 'GenericProfile)))
    (GenericProfile.jinit_1 this l_node)
    this))

(defun GenericProfile.jinit_1 (this l_node)
  (JR.overload (list
    (list (function GenericProfile.jinit_1__1) (list "?" "L:Node"))
    (list (function GenericProfile.jinit_1__2) (list "?" "S"))) this l_node))

(defun GenericProfile.jinit_1__1 (this l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let (l_nodeList l_profileNode l_genericProfileDataWorkerType l_index)
    (cl-block jreturn
        (jm_setName_1 this (DomNodeHelper.jm_getTextNodeValue_1 l_node))
        (setf (JR.lexicalField this 'f_vector) (BasicArrayListD.jnew_0))
        (setf l_nodeList (jm_getChildNodes_0 l_node))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Name: " (jm_getName_0 this)) " Child Nodes: ") (JR.str (jm_getLength_0 l_nodeList))) this "Contructor")
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                (cl-block jcontinue
            (setf l_profileNode (jm_item_1 l_nodeList l_index))
            (if (= (jm_compareTo_1 (jm_getNodeName_0 l_profileNode) (GenericProfileDataWorkerData.jstatic_NAME)) 0)
                (progn
                (setf l_genericProfileDataWorkerType (GenericProfileDataWorkerType.jm_getInstance_1 l_profileNode))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Adding GenericProfileDataWorkerType: " (jm_toString_0 l_genericProfileDataWorkerType)) this "Contructor")
                (jm_add_1 (JR.lexicalField this 'f_vector) l_genericProfileDataWorkerType))))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(defun GenericProfile.jinit_1__2 (this l_name)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (jm_setName_1 this l_name)
        (setf (JR.lexicalField this 'f_vector) (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_getGenericProfileDataWorkerTypeVector_0) (cl-defgeneric jm_getGenericProfileDataWorkerTypeVector_0 (this)))
(cl-defmethod jm_getGenericProfileDataWorkerTypeVector_0 ((this GenericProfile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_vector)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this GenericProfile) l_genericProfileDataWorkerType)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_vector) l_genericProfileDataWorkerType))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_vector) l_genericProfileDataWorkerType))))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this GenericProfile) l_genericProfileDataWorkerType)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_vector) l_genericProfileDataWorkerType))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this GenericProfile) l_document)
  (let (l_node l_size l_genericProfileDataWorkerType l_index)
    (cl-block jreturn
        (setf l_node (ModDomHelper.jm_createTextNode_3 l_document (GenericProfileData.jstatic_NAME) (JR.lexicalField this 'f_name)))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_vector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_genericProfileDataWorkerType (jm_get_1 (JR.lexicalField this 'f_vector) l_index))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 l_genericProfileDataWorkerType l_document)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this GenericProfile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this GenericProfile) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_getGenericProfileActions_0) (cl-defgeneric jm_getGenericProfileActions_0 (this)))
(cl-defmethod jm_getGenericProfileActions_0 ((this GenericProfile))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_genericProfileActions)))))

    
(unless (fboundp 'jm_setGenericProfileActions_1) (cl-defgeneric jm_setGenericProfileActions_1 (this p1)))
(cl-defmethod jm_setGenericProfileActions_1 ((this GenericProfile) l_genericProfileActions)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_genericProfileActions) l_genericProfileActions))))


(JR.classPackage "GenericProfile" "org.allbinary.input.automation.module.generic.configuration.profile")

