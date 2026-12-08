;;; -*- lexical-binding: t; -*-
;;;; 
;;;; To change this license header, choose License Headers in Project Properties. 
;;;; To change this template file, choose Tools | Templates 
;;;; and open the template in the editor.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.input.motion.button

(defclass TouchButtonResource (JObject)
  ((f_RESOURCE :initform nil)
   (f_HINT :initform nil)))

    
(defun TouchButtonResource.jnew_2 (l_resource l_hint)
  (let ((this (make-instance 'TouchButtonResource)))
    (TouchButtonResource.jinit_2 this l_resource l_hint)
    this))

(defun TouchButtonResource.jinit_2 (this l_resource l_hint)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_RESOURCE) l_resource)
        (setf (JR.lexicalField this 'f_HINT) l_hint)))
  this)


(JR.classPackage "TouchButtonResource" "org.allbinary.input.motion.button")

