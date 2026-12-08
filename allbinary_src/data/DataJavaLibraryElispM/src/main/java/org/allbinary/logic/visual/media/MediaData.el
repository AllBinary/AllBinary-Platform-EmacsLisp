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
;;;; package org.allbinary.logic.visual.media

(defclass MediaData (JObject)
  ((f_name :initform nil)
   (f_type :initform nil)
   (f_extension :initform nil)))

(defvar MediaData.jcell_hashMap :jnone)
(defun MediaData.jstatic_hashMap ()
  (when (eq MediaData.jcell_hashMap :jnone) (setq MediaData.jcell_hashMap nil) (setq MediaData.jcell_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0))))
  MediaData.jcell_hashMap)
(defun MediaData.jset_hashMap (value) (setq MediaData.jcell_hashMap value))
(gv-define-simple-setter MediaData.jstatic_hashMap MediaData.jset_hashMap)

    
(defun MediaData.jnew_1 (l_a_Name)
  (let ((this (make-instance 'MediaData)))
    (MediaData.jinit_1 this l_a_Name)
    this))

(defun MediaData.jinit_1 (this l_a_Name)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_a_Name)
        (setf (JR.lexicalField this 'f_extension) (JR.concat "." (JR.lexicalField this 'f_name)))
        (setf (JR.lexicalField this 'f_type) (slot-value (MediaTypeData.jm_getInstance_0) 'f_NOT_RESIZABLE_MEDIA))
        (jm_put_2 (MediaData.jstatic_hashMap) l_a_Name this)))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this MediaData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this MediaData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_type)))))

    
(unless (fboundp 'jm_getExtension_0) (cl-defgeneric jm_getExtension_0 (this)))
(cl-defmethod jm_getExtension_0 ((this MediaData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_extension)))))

    
(unless (fboundp 'jm_isConvertableTo_1) (cl-defgeneric jm_isConvertableTo_1 (this p1)))
(cl-defmethod jm_isConvertableTo_1 ((this MediaData) l_mediaData)
  (let ()
    (cl-block jreturn
        (if (and (eq this (slot-value (MediaDataFactory.jm_getInstance_0) 'f_GIF)) (eq l_mediaData (slot-value (MediaDataFactory.jm_getInstance_0) 'f_JPG)))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this MediaData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getName_0 this)))))

    
(defun MediaData.jm_get_1 (l_a_Name)
  (let (l_mediaData)
    (cl-block jreturn
        (setf l_mediaData (jm_get_1 (MediaData.jstatic_hashMap) l_a_Name))
        (if (not (null l_mediaData))
            (progn
            (cl-return-from jreturn l_mediaData))
            (progn
            (JR.throw (JR.newException "Exception" "No Such MediaData")))))))

    
(defun MediaData.jm_getDefault_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (MediaDataFactory.jm_getInstance_0) 'f_JPG)))))

    
(defun MediaData.jm_toHashMap_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MediaData.jstatic_hashMap)))))


(JR.classPackage "MediaData" "org.allbinary.logic.visual.media")

