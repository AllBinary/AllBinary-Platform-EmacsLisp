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

(defclass CategoryUtil (JObject)
  ())

    
(defun CategoryUtil.jnew_0 ()
  (let ((this (make-instance 'CategoryUtil)))
    (CategoryUtil.jinit_0 this)
    this))

(defun CategoryUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun CategoryUtil.jm_getPathLevel_1 (l_categoryPath)
  (let (l_count)
    (cl-block jreturn
        (setf l_count (StringUtils.jm_countMatches_2 (jm_toString_0 l_categoryPath) (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR)))
        (cl-return-from jreturn l_count))))

    
(defun CategoryUtil.jm_getNameFromNode_1 (l_node)
  (let (l_attributes l_attrNode l_labelNode)
    (cl-block jreturn
        (setf l_attributes (jm_getAttributes_0 l_node))
        (setf l_attrNode (jm_getNamedItem_1 l_attributes (slot-value (CategoryData.jm_getInstance_0) 'f_LABEL)))
        (if (not (null l_attrNode))
            (progn
            (cl-return-from jreturn (jm_getValue_0 l_attrNode)))
            (progn
            (setf l_labelNode (DomSearchHelper.jm_getNodeNoThrow_2 (slot-value (CategoryData.jm_getInstance_0) 'f_LABEL) (jm_getChildNodes_0 l_node)))
            (if (not (null l_labelNode))
                (progn
                (cl-return-from jreturn (DomNodeHelper.jm_getTextNodeValue_1 l_labelNode))))))
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))


(JR.classPackage "CategoryUtil" "org.allbinary.business.category")

