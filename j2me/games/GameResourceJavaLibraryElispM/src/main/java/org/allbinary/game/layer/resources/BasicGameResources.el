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
;;;; package org.allbinary.game.layer.resources

(defclass BasicGameResources (JObject)
  ((f_logUtil :initform nil)
   (f_RESOURCE :initform nil)
   (f_RESOURCE_DESTROY :initform nil)))

(defvar BasicGameResources.jcell_stringBuffer :jnone)
(defun BasicGameResources.jstatic_stringBuffer ()
  (when (eq BasicGameResources.jcell_stringBuffer :jnone) (setq BasicGameResources.jcell_stringBuffer nil) (setq BasicGameResources.jcell_stringBuffer (StringMaker.jnew_0)))
  BasicGameResources.jcell_stringBuffer)
(defun BasicGameResources.jset_stringBuffer (value) (setq BasicGameResources.jcell_stringBuffer value))
(gv-define-simple-setter BasicGameResources.jstatic_stringBuffer BasicGameResources.jset_stringBuffer)

    
(defun BasicGameResources.jnew_0 ()
  (let ((this (make-instance 'BasicGameResources)))
    (BasicGameResources.jinit_0 this)
    this))

(defun BasicGameResources.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_RESOURCE) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_RESOURCE_DESTROY) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this BasicGameResources) l_ROOT l_SIZE)
  (let (l_scale l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_scale (jm_intValue_0 (jm_getValue_0 (slot-value (GameConfigurationCentral.jm_getInstance_0) 'f_SCALE))))
            (if (and (> l_scale 1) (< (JR.i32 (- l_scale 1)) (length l_SIZE)))
                (progn
                (jm_append_2 this l_ROOT (aref l_SIZE (JR.i32 (- l_scale 1)))))
                (progn
                (JR.throw (JR.newException "Exception" (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Invalid Value: ") l_scale))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_INIT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_append_2) (cl-defgeneric jm_append_2 (this p1 p2)))
(cl-defmethod jm_append_2 ((this BasicGameResources) l_ROOT l_sizeString)
  (let (l_DESTROY l_string)
    (cl-block jreturn
        (setf l_DESTROY "_destroy")
        (setf l_string (jm_getString_0 this))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_ROOT)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_string)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_sizeString)
        (setf (JR.lexicalField this 'f_RESOURCE) (JR.toString (BasicGameResources.jstatic_stringBuffer)))
        (jm_delete_2 (BasicGameResources.jstatic_stringBuffer) 0 (jm_length_0 (BasicGameResources.jstatic_stringBuffer)))
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_ROOT)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_DESTROY)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_string)
        (jm_append_1 (BasicGameResources.jstatic_stringBuffer) l_sizeString)
        (setf (JR.lexicalField this 'f_RESOURCE_DESTROY) (JR.toString (BasicGameResources.jstatic_stringBuffer))))))

    
(unless (fboundp 'jm_getString_0) (cl-defgeneric jm_getString_0 (this)))
(cl-defmethod jm_getString_0 ((this BasicGameResources))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getName_0 (GameGraphicsResourceUtil.jm_getInstance_0))))))


(JR.classPackage "BasicGameResources" "org.allbinary.game.layer.resources")

