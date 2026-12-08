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
;;;; package org.allbinary.media.image.cache

(defclass BufferedImageInfoFactory (JObject)
  ())

(defvar BufferedImageInfoFactory.jcell_hashMap :jnone)
(defun BufferedImageInfoFactory.jstatic_hashMap ()
  (when (eq BufferedImageInfoFactory.jcell_hashMap :jnone) (setq BufferedImageInfoFactory.jcell_hashMap nil) (setq BufferedImageInfoFactory.jcell_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0))))
  BufferedImageInfoFactory.jcell_hashMap)
(defun BufferedImageInfoFactory.jset_hashMap (value) (setq BufferedImageInfoFactory.jcell_hashMap value))
(gv-define-simple-setter BufferedImageInfoFactory.jstatic_hashMap BufferedImageInfoFactory.jset_hashMap)

    
(defun BufferedImageInfoFactory.jnew_0 ()
  (let ((this (make-instance 'BufferedImageInfoFactory)))
    (BufferedImageInfoFactory.jinit_0 this)
    this))

(defun BufferedImageInfoFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun BufferedImageInfoFactory.jm_getInstance_3 (l_width l_height l_type)
  (let (l_stringbuffer l_key l_bufferedImageInfo)
    (cl-block jreturn
        (setf l_stringbuffer (StringMaker.jnew_0))
        (jm_appendint_1 l_stringbuffer l_width)
        (jm_appendint_1 l_stringbuffer l_height)
        (jm_appendint_1 l_stringbuffer l_type)
        (setf l_key (jm_toString_0 l_stringbuffer))
        (setf l_bufferedImageInfo (jm_get_1 (BufferedImageInfoFactory.jstatic_hashMap) l_key))
        (if (null l_bufferedImageInfo)
            (progn
            (setf l_bufferedImageInfo (BufferedImageInfo.jnew_3 l_width l_height l_type))
            (jm_put_2 (BufferedImageInfoFactory.jstatic_hashMap) l_key l_bufferedImageInfo)))
        (cl-return-from jreturn l_bufferedImageInfo))))


(JR.classPackage "BufferedImageInfoFactory" "org.allbinary.media.image.cache")

