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
;;;; package org.allbinary.logic.util.cache

(defclass KeylessBasicArrayListCache (IndexedBasicArrayListCache)
  ((f_logUtil :initform nil)
   (f_basicArrayListUtil :initform nil)))

    
(defun KeylessBasicArrayListCache.jnew_0 ()
  (let ((this (make-instance 'KeylessBasicArrayListCache)))
    (KeylessBasicArrayListCache.jinit_0 this)
    this))

(defun KeylessBasicArrayListCache.jinit_0 (this)
  (JR.superInit "IndexedBasicArrayListCache" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this KeylessBasicArrayListCache))
  (let (l_list)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (>= (JR.lexicalField this 'f_index) (jm_size_0 (JR.lexicalField this 'f_list)))
                (progn
                (jm_addDefault_0 this)))
            (setf l_list (jm_getAt_1 this (prog1 (JR.lexicalField this 'f_index) (setf (JR.lexicalField this 'f_index) (JR.i32 (+ (JR.lexicalField this 'f_index) 1))))))
            (cl-return-from jreturn l_list)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)
            (cl-return-from jreturn (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this KeylessBasicArrayListCache))
  (let (l_basicArrayList l_index)
    (cl-block jreturn
        (JR.superCall (quote IndexedBasicArrayListCache) (function jm_clear_0) this)
        (setf l_basicArrayList nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_list)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_basicArrayList (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
            (jm_clear_0 l_basicArrayList))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this KeylessBasicArrayListCache))
  (let (l_stringBuffer l_S_LABEL l_basicArrayList l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "S: ")
        (jm_appendint_1 l_stringBuffer (jm_size_0 (JR.lexicalField this 'f_list)))
        (setf l_S_LABEL " s: ")
        (setf l_basicArrayList nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_list)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_append_1 l_stringBuffer l_S_LABEL)
            (setf l_basicArrayList (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
            (jm_appendint_1 l_stringBuffer (jm_size_0 l_basicArrayList)))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "KeylessBasicArrayListCache" "IndexedBasicArrayListCache")


(JR.classPackage "KeylessBasicArrayListCache" "org.allbinary.logic.util.cache")

