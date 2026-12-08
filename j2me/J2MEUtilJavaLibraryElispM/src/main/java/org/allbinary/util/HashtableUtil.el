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
;;;; package org.allbinary.util

(defclass HashtableUtil (JObject)
  ((f_enumerationUtil :initform nil)))

(defvar HashtableUtil.jcell_instance :jnone)
(defun HashtableUtil.jstatic_instance ()
  (when (eq HashtableUtil.jcell_instance :jnone) (setq HashtableUtil.jcell_instance nil) (setq HashtableUtil.jcell_instance (HashtableUtil.jnew_0)))
  HashtableUtil.jcell_instance)
(defun HashtableUtil.jset_instance (value) (setq HashtableUtil.jcell_instance value))
(gv-define-simple-setter HashtableUtil.jstatic_instance HashtableUtil.jset_instance)

(defun HashtableUtil.jnew_0 ()
  (let ((this (make-instance 'HashtableUtil)))
    (HashtableUtil.jinit_0 this)
    this))

(defun HashtableUtil.jinit_0 (this)
    (setf (slot-value this 'f_enumerationUtil) (EnumerationUtil.jm_getInstance_0))
  this)

    
(defun HashtableUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HashtableUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_putAll_2) (cl-defgeneric jm_putAll_2 (this p1 p2)))
(cl-defmethod jm_putAll_2 ((this HashtableUtil) l_fromHashtable l_hashtable)
  (let (l_enumeration l_keyCanBeNull l_valueCanBeNull)
    (cl-block jreturn
        (setf l_enumeration (jm_keys_0 l_fromHashtable))
        (setf l_keyCanBeNull nil)
        (setf l_valueCanBeNull nil)
        (cl-block jbreak (while (jm_hasMoreElements_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration)
                (cl-block jcontinue
            (setf l_keyCanBeNull (jm_nextElement_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration))
            (setf l_valueCanBeNull (jm_get_1 l_hashtable l_keyCanBeNull))
            (if (null l_valueCanBeNull)
                (progn
                nil)
                (progn
                (jm_put_2 l_hashtable l_keyCanBeNull l_valueCanBeNull)))))))))

    
(unless (fboundp 'jm_getKeysAsArray_1) (cl-defgeneric jm_getKeysAsArray_1 (this p1)))
(cl-defmethod jm_getKeysAsArray_1 ((this HashtableUtil) l_hashtable)
  (let (l_objectArray l_index l_enumeration)
    (cl-block jreturn
        (setf l_objectArray (JR.newArray nil (jm_size_0 l_hashtable)))
        (setf l_index 0)
        (setf l_enumeration (jm_keys_0 l_hashtable))
        (cl-block jbreak (while (jm_hasMoreElements_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration)
                (cl-block jcontinue
            (setf (aref l_objectArray (prog1 l_index (setf l_index (JR.i32 (+ l_index 1))))) (jm_nextElement_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration)))))
        (cl-return-from jreturn l_objectArray))))

    
(unless (fboundp 'jm_getKeysAsList_1) (cl-defgeneric jm_getKeysAsList_1 (this p1)))
(cl-defmethod jm_getKeysAsList_1 ((this HashtableUtil) l_hashtable)
  (let (l_list l_enumeration)
    (cl-block jreturn
        (setf l_list (BasicArrayListS.jnew_1 (jm_size_0 l_hashtable)))
        (setf l_enumeration (jm_keys_0 l_hashtable))
        (cl-block jbreak (while (jm_hasMoreElements_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration)
                (cl-block jcontinue
            (jm_add_1 l_list (jm_nextElement_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration)))))
        (cl-return-from jreturn l_list))))


(JR.classPackage "HashtableUtil" "org.allbinary.util")

