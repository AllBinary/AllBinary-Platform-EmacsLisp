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
;;;; package org.allbinary.layer

(defclass LayerManagerLoggingBase (JObject)
  ())

(defun LayerManagerLoggingBase.jnew_0 ()
  (let ((this (make-instance 'LayerManagerLoggingBase)))
    (LayerManagerLoggingBase.jinit_0 this)
    this))

(defun LayerManagerLoggingBase.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_append_1) (cl-defgeneric jm_append_1 (this p1)))
(cl-defmethod jm_append_1 ((this LayerManagerLoggingBase) l_layerInterface)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_appendAt_2) (cl-defgeneric jm_appendAt_2 (this p1 p2)))
(cl-defmethod jm_appendAt_2 ((this LayerManagerLoggingBase) l_layerInterface l_index)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this LayerManagerLoggingBase) l_layerInterface)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_removeResult_3) (cl-defgeneric jm_removeResult_3 (this p1 p2 p3)))
(cl-defmethod jm_removeResult_3 ((this LayerManagerLoggingBase) l_layerManager l_layerInterface l_result)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this LayerManagerLoggingBase))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "LayerManagerLoggingBase" "org.allbinary.layer")

