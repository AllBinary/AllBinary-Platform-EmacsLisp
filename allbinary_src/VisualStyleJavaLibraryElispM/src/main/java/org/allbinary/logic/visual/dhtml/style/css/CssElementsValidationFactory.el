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
;;;; package org.allbinary.logic.visual.dhtml.style.css

(defclass CssElementsValidationFactory (JObject)
  ())

    
(defun CssElementsValidationFactory.jnew_0 ()
  (let ((this (make-instance 'CssElementsValidationFactory)))
    (CssElementsValidationFactory.jinit_0 this)
    this))

(defun CssElementsValidationFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun CssElementsValidationFactory.jm_getInstance_1__1 (l_cssElementStyleNodeList)
  (let (l_styles l_size l_cssElementStyleNode l_cssValidationInterface l_index)
    (cl-block jreturn
        (setf l_styles (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 l_cssElementStyleNodeList))
        (setf l_cssElementStyleNode nil)
        (setf l_cssValidationInterface nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_cssElementStyleNode (jm_get_1 l_cssElementStyleNodeList l_index))
            (setf l_cssValidationInterface (CssElementValidationFactory.jm_getInstance_1 l_cssElementStyleNode))
            (jm_add_1 l_styles l_cssValidationInterface))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_styles))))

    
(defun CssElementsValidationFactory.jm_getInstance_1__2 (l_hashMap)
  (let (l_styles)
    (cl-block jreturn
        (setf l_styles (BasicArrayListD.jnew_0))
        (cl-return-from jreturn l_styles))))

(defun CssElementsValidationFactory.jm_getInstance_1 (l_hashMap)
  (JR.overload (list
    (list (function CssElementsValidationFactory.jm_getInstance_1__1) (list "L:BasicArrayList"))
    (list (function CssElementsValidationFactory.jm_getInstance_1__2) (list "L:HashMap"))) l_hashMap))


(JR.classPackage "CssElementsValidationFactory" "org.allbinary.logic.visual.dhtml.style.css")

