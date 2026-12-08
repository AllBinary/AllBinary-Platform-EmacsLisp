;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary

;AndroidToJ2ME
(defclass J2SEUtil (JObject)
  ())

(defvar J2SEUtil.jcell_instance :jnone)
(defun J2SEUtil.jstatic_instance ()
  (when (eq J2SEUtil.jcell_instance :jnone) (setq J2SEUtil.jcell_instance nil) (setq J2SEUtil.jcell_instance (J2SEUtil.jnew_0)))
  J2SEUtil.jcell_instance)
(defun J2SEUtil.jset_instance (value) (setq J2SEUtil.jcell_instance value))
(gv-define-simple-setter J2SEUtil.jstatic_instance J2SEUtil.jset_instance)

(defun J2SEUtil.jnew_0 ()
  (let ((this (make-instance 'J2SEUtil)))
    (J2SEUtil.jinit_0 this)
    this))

(defun J2SEUtil.jinit_0 (this)
  this)

    
(defun J2SEUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (J2SEUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getHashMapAsArray_1) (cl-defgeneric jm_getHashMapAsArray_1 (this p1)))
(cl-defmethod jm_getHashMapAsArray_1 ((this J2SEUtil) l_hashMap)
  (let (l_objectArray)
    (cl-block jreturn
        (setf l_objectArray (jm_toArray_0 (jm_keySet_0 l_hashMap)))
        (cl-return-from jreturn l_objectArray))))

    
(unless (fboundp 'jm_getMapAsArray_1) (cl-defgeneric jm_getMapAsArray_1 (this p1)))
(cl-defmethod jm_getMapAsArray_1 ((this J2SEUtil) l_map)
  (let (l_objectArray)
    (cl-block jreturn
        (setf l_objectArray (jm_toArray_0 (jm_keySet_0 l_map)))
        (cl-return-from jreturn l_objectArray))))

    
(unless (fboundp 'jm_getSetAsArray_1) (cl-defgeneric jm_getSetAsArray_1 (this p1)))
(cl-defmethod jm_getSetAsArray_1 ((this J2SEUtil) l_set)
  (let (l_objectArray)
    (cl-block jreturn
        (setf l_objectArray (jm_toArray_0 l_set))
        (cl-return-from jreturn l_objectArray))))


(JR.classPackage "J2SEUtil" "org.allbinary")

