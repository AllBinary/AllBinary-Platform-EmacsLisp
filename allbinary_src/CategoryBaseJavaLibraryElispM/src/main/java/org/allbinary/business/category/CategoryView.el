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

(defclass CategoryView (JObject)
  ((f_logUtil :initform nil)
   (f_categoryInterface :initform nil)))

(JR.registerInterfaces (quote CategoryView) (quote (DomNodeInterface )))

    
(defun CategoryView.jnew_1 (l_categoryInterface)
  (let ((this (make-instance 'CategoryView)))
    (CategoryView.jinit_1 this l_categoryInterface)
    this))

(defun CategoryView.jinit_1 (this l_categoryInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryInterface) l_categoryInterface)))
  this)

    
(unless (fboundp 'jm_getCategoryInterface_0) (cl-defgeneric jm_getCategoryInterface_0 (this)))
(cl-defmethod jm_getCategoryInterface_0 ((this CategoryView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_categoryInterface)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this CategoryView) l_document)
  (let (l_node l_childCategoryVector l_size l_anyType l_categoryPropertiesInterface l_isImpl l_categoryInterface l_childCategoryNode l_i)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (slot-value (CategoryData.jm_getInstance_0) 'f_NAME)))
        (setf l_childCategoryVector (jm_getChildNodes_0 (JR.lexicalField this 'f_categoryInterface)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Number Of Children: " (JR.str (jm_size_0 l_childCategoryVector))) this "toXmlNode")))
        (setf l_size (jm_size_0 l_childCategoryVector))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_anyType (jm_get_1 l_childCategoryVector l_i))
            (setf l_categoryPropertiesInterface nil)
            (if (InterfaceUtil.jm_isImplemented_2 "CategoryPropertiesInterface" l_anyType)
                (progn
                (setf l_categoryPropertiesInterface l_anyType))
                (if (InterfaceUtil.jm_isImplemented_2 "CategoryInterface" l_anyType)
                (progn
                (setf l_categoryInterface l_anyType)
                (setf l_categoryPropertiesInterface (jm_getProperties_0 l_categoryInterface)))
                (progn
                (setf l_isImpl (InterfaceUtil.jm_viewAll_2 (JR.className l_anyType) (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE)))
                (JR.throw (JR.newException "Exception" (JR.concat (JR.concat (JR.unescape "CategoryView found unknown object.\\n") "Show Testing:") l_isImpl))))))
            (setf l_childCategoryNode (jm_toXmlNode_1 (CategoryPropertiesView.jnew_1 l_categoryPropertiesInterface) l_document))
            (jm_appendChild_1 l_node l_childCategoryNode))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "CategoryView" "DomNodeInterface")


(JR.classPackage "CategoryView" "org.allbinary.business.category")

