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

(defclass DomNodeListHelper (JObject)
  ())

(defun DomNodeListHelper.jnew_0 ()
  (let ((this (make-instance 'DomNodeListHelper)))
    (DomNodeListHelper.jinit_0 this)
    this))

(defun DomNodeListHelper.jinit_0 (this)
  this)

    
(defun DomNodeListHelper.jm_getVector_1 (l_nodeList)
  (let (l_vector l_size l_index)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (setf l_size (jm_getLength_0 l_nodeList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_add_1 l_vector (DomNodeHelper.jm_getTextNodeValue_1 (jm_item_1 l_nodeList l_index))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_vector))))


(JR.classPackage "DomNodeListHelper" "org.allbinary.data.tree.dom")

