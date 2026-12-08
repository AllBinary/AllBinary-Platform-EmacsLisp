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
;;;; package org.allbinary.logic.visual.dhtml.style.css.property

(defclass CssPropertiesValidationFactory (JObject)
  ())

    
(defun CssPropertiesValidationFactory.jnew_0 ()
  (let ((this (make-instance 'CssPropertiesValidationFactory)))
    (CssPropertiesValidationFactory.jinit_0 this)
    this))

(defun CssPropertiesValidationFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun CssPropertiesValidationFactory.jm_getInstance_1__1 (l_nodeList)
  (let (l_propertiesVector l_node l_cssPropertyValidationInterface l_index)
    (cl-block jreturn
        (setf l_propertiesVector (BasicArrayListD.jnew_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                (cl-block jcontinue
            (setf l_node (jm_item_1 l_nodeList l_index))
            (if (= (jm_compareTo_1 (jm_getNodeName_0 l_node) (slot-value (CssPropertyData.jm_getInstance_0) 'f_NAME)) 0)
                (progn
                (setf l_cssPropertyValidationInterface (CssPropertyValidationFactory.jm_getInstance_1 l_node))
                (jm_add_1 l_propertiesVector l_cssPropertyValidationInterface))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_propertiesVector))))

    
(defun CssPropertiesValidationFactory.jm_getInstance_1__2 (l_hashMap)
  (let (l_styles)
    (cl-block jreturn
        (setf l_styles (BasicArrayListD.jnew_0))
        (cl-return-from jreturn l_styles))))

(defun CssPropertiesValidationFactory.jm_getInstance_1 (l_hashMap)
  (JR.overload (list
    (list (function CssPropertiesValidationFactory.jm_getInstance_1__1) (list "L:NodeList"))
    (list (function CssPropertiesValidationFactory.jm_getInstance_1__2) (list "L:HashMap"))) l_hashMap))


(JR.classPackage "CssPropertiesValidationFactory" "org.allbinary.logic.visual.dhtml.style.css.property")

