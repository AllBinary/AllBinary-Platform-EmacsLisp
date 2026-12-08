;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass LayerUtil (JObject)
  ())

(defvar LayerUtil.jcell_HASHTABLE :jnone)
(defun LayerUtil.jstatic_HASHTABLE ()
  (when (eq LayerUtil.jcell_HASHTABLE :jnone) (setq LayerUtil.jcell_HASHTABLE nil) (setq LayerUtil.jcell_HASHTABLE "Hashtable: "))
  LayerUtil.jcell_HASHTABLE)
(defun LayerUtil.jset_HASHTABLE (value) (setq LayerUtil.jcell_HASHTABLE value))
(gv-define-simple-setter LayerUtil.jstatic_HASHTABLE LayerUtil.jset_HASHTABLE)

(defun LayerUtil.jnew_0 ()
  (let ((this (make-instance 'LayerUtil)))
    (LayerUtil.jinit_0 this)
    this))

(defun LayerUtil.jinit_0 (this)
  this)

    
(defun LayerUtil.jm_toString_4 (l_hashtable l_x l_y l_z)
  (let (l_commonSeps l_positionStrings l_stringBuffer)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_positionStrings (PositionStrings.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (LayerUtil.jstatic_HASHTABLE))
        (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) l_hashtable))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_X_LABEL))
        (jm_appendint_1 l_stringBuffer l_x)
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_Y_LABEL))
        (jm_appendint_1 l_stringBuffer l_y)
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_Z_LABEL))
        (jm_appendint_1 l_stringBuffer l_z)
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "LayerUtil" "org.allbinary.game.layer")

