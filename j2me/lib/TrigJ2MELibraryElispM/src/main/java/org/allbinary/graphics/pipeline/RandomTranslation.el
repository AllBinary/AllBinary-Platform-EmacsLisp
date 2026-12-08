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
;;;; package org.allbinary.graphics.pipeline

(defclass RandomTranslation (JObject)
  ())

(defun RandomTranslation.jnew_0 ()
  (let ((this (make-instance 'RandomTranslation)))
    (RandomTranslation.jinit_0 this)
    this))

(defun RandomTranslation.jinit_0 (this)
  this)

    
(defun RandomTranslation.jm_getInstance_2 (l_vector l_howMuch)
  (let (l_myRandomFactory l_x l_y l_graphicsPipe)
    (cl-block jreturn
        (setf l_myRandomFactory (MyRandomFactory.jm_getInstance_0))
        (setf l_x (JR.i32 (- (jm_getNextInt_1 l_myRandomFactory l_howMuch))))
        (setf l_y (jm_getNextInt_1 l_myRandomFactory l_howMuch))
        (setf l_graphicsPipe (BasicGraphicsPipeline.jnew_1 l_vector))
        (jm_createMatrix_0 l_graphicsPipe)
        (jm_translate_2 l_graphicsPipe l_x l_y)
        (cl-return-from jreturn (jm_getMatrix_0 l_graphicsPipe)))))


(JR.classPackage "RandomTranslation" "org.allbinary.graphics.pipeline")

