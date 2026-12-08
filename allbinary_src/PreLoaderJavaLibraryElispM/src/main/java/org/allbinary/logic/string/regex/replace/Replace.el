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
;;;; package org.allbinary.logic.string.regex.replace

(defclass Replace (JObject)
  ((f_logUtil :initform nil)
   (f_j2seUtil :initform nil)
   (f_REPLACERS_ :initform nil)
   (f_ALL :initform nil)
   (f_FOUND_KEY :initform nil)
   (f_hashMap :initform nil)))

    
(defun Replace.jnew_2 (l_key l_value)
  (let ((this (make-instance 'Replace)))
    (Replace.jinit_2 this l_key l_value)
    this))

(defun Replace.jinit_2 (this l_key l_value)
  (JR.overload (list
    (list (function Replace.jinit_2__1) (list "?" "S" "S"))
    (list (function Replace.jinit_2__2) (list "?" "[L" "[L"))) this l_key l_value))

(defun Replace.jinit_2__1 (this l_key l_value)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_j2seUtil) (J2SEUtil.jm_getInstance_0))
    (setf (slot-value this 'f_REPLACERS_) "Replacers: ")
    (setf (slot-value this 'f_ALL) "all")
    (setf (slot-value this 'f_FOUND_KEY) "found key total: ")
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 (JR.lexicalField this 'f_hashMap) (vector l_key) (vector l_value))))
  this)

    
(defun Replace.jinit_2__2 (this l_keys l_values)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_j2seUtil) (J2SEUtil.jm_getInstance_0))
    (setf (slot-value this 'f_REPLACERS_) "Replacers: ")
    (setf (slot-value this 'f_ALL) "all")
    (setf (slot-value this 'f_FOUND_KEY) "found key total: ")
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 (JR.lexicalField this 'f_hashMap) l_keys l_values)))
  this)

    
(defun Replace.jnew_1 (l_hashMap)
  (let ((this (make-instance 'Replace)))
    (Replace.jinit_1 this l_hashMap)
    this))

(defun Replace.jinit_1 (this l_hashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_j2seUtil) (J2SEUtil.jm_getInstance_0))
    (setf (slot-value this 'f_REPLACERS_) "Replacers: ")
    (setf (slot-value this 'f_ALL) "all")
    (setf (slot-value this 'f_FOUND_KEY) "found key total: ")
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hashMap) l_hashMap)))
  this)

    
(unless (fboundp 'jm_all_1) (cl-defgeneric jm_all_1 (this p1)))
(cl-defmethod jm_all_1 ((this Replace) l_replace)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_upTo_2 this l_replace (Integer.jstatic_MIN_VALUE))))))

    
(unless (fboundp 'jm_upTo_2) (cl-defgeneric jm_upTo_2 (this p1 p2)))
(cl-defmethod jm_upTo_2 ((this Replace) l_replace l_total)
  (let (l_newStringBuffer l_totalNumberOfReplaces l_keys l_values l_keyArray l_size l_foundTotal l_index l_nextKey l_end l_nextSecondKey l_begin2 l_begin l_end2 l_index2)
    (cl-block jreturn
        (setf l_newStringBuffer (StringMaker.jnew_0))
        (setf l_totalNumberOfReplaces 0)
        (setf l_keys nil)
        (setf l_values nil)
        (setf l_keyArray (jm_getHashMapAsArray_1 (JR.lexicalField this 'f_j2seUtil) (JR.lexicalField this 'f_hashMap)))
        (setf l_size (length l_keyArray))
        (progn
            (setf l_index2 0)
            (cl-block jbreak (while (< l_index2 l_size)
                (cl-block jcontinue
            (setf l_keys (aref l_keyArray l_index2))
            (setf l_values (jm_get_1 (JR.lexicalField this 'f_hashMap) l_keys))
            (setf l_foundTotal 0)
            (setf l_index 0)
            (setf l_nextKey nil)
            (setf l_end 0)
            (setf l_nextSecondKey nil)
            (setf l_begin2 0)
            (cl-block jbreak (while (< l_index (length l_replace))
                    (cl-block jcontinue
                (setf l_begin (JR.indexOf l_replace (aref l_keys 0) l_index))
                (if (/= l_begin (JR.i32 (- 1)))
                    (progn
                    (setf l_foundTotal (JR.i64 (+ l_foundTotal 1)))
                    (if (= (JR.rem l_foundTotal 100) 0)
                        (progn
                        (JR.println (JR.concat (JR.lexicalField this 'f_FOUND_KEY) (JR.str l_foundTotal)))))
                    (setf l_nextKey (aref l_keys 0))
                    (setf l_end (JR.i32 (+ l_begin (length l_nextKey))))
                    (jm_delete_2 l_newStringBuffer 0 (jm_length_0 l_newStringBuffer))
                    (jm_append_1 l_newStringBuffer (JR.substring l_replace 0 l_begin))
                    (jm_append_1 l_newStringBuffer (aref l_values 0))
                    (setf l_index (jm_length_0 l_newStringBuffer))
                    (jm_append_1 l_newStringBuffer (JR.substring l_replace l_end (length l_replace)))
                    (setf l_replace (jm_toString_0 l_newStringBuffer))
                    (if (> (length l_keys) 1)
                        (progn
                        (setf l_nextSecondKey (aref l_keys 1))
                        (setf l_begin2 (JR.indexOf l_replace l_nextSecondKey l_index))
                        (if (/= l_begin2 (JR.i32 (- 1)))
                            (progn
                            (setf l_end2 (JR.i32 (+ l_begin2 (length l_nextSecondKey))))
                            (jm_delete_2 l_newStringBuffer 0 (jm_length_0 l_newStringBuffer))
                            (jm_append_1 l_newStringBuffer (JR.substring l_replace 0 l_begin2))
                            (jm_append_1 l_newStringBuffer (aref l_values 1))
                            (setf l_index (jm_length_0 l_newStringBuffer))
                            (jm_append_1 l_newStringBuffer (JR.substring l_replace l_end2 (length l_replace)))
                            (setf l_replace (jm_toString_0 l_newStringBuffer))))))
                    (setf l_totalNumberOfReplaces (JR.i32 (+ l_totalNumberOfReplaces 1)))
                    (if (and (/= l_total (Integer.jstatic_MIN_VALUE)) (>= l_totalNumberOfReplaces l_total))
                        (progn
                        (cl-return-from jbreak))))
                    (progn
                    (cl-return-from jbreak)))))))
                (setf l_index2 (JR.i32 (+ l_index2 1))))))
        (if (> l_totalNumberOfReplaces 0)
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_REPLACE))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Total Number Of Replaces: " (JR.str l_totalNumberOfReplaces)) this (JR.lexicalField this 'f_ALL))))))
        (cl-return-from jreturn l_replace))))

    
(unless (fboundp 'jm_line_1) (cl-defgeneric jm_line_1 (this p1)))
(cl-defmethod jm_line_1 ((this Replace) l_replace)
  (let (l_newStringBuffer l_totalNumberOfReplaces l_key l_value l_keyArray l_size l_index l_begin l_end l_index2)
    (cl-block jreturn
        (setf l_newStringBuffer (StringMaker.jnew_0))
        (setf l_totalNumberOfReplaces 0)
        (setf l_key nil)
        (setf l_value nil)
        (setf l_keyArray (jm_getHashMapAsArray_1 (JR.lexicalField this 'f_j2seUtil) (JR.lexicalField this 'f_hashMap)))
        (setf l_size (length l_keyArray))
        (progn
            (setf l_index2 0)
            (cl-block jbreak (while (< l_index2 l_size)
                (cl-block jcontinue
            (setf l_key (aref l_keyArray l_index2))
            (setf l_value (jm_get_1 (JR.lexicalField this 'f_hashMap) l_key))
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_replace))
                    (cl-block jcontinue
                (jm_delete_2 l_newStringBuffer 0 (jm_length_0 l_newStringBuffer))
                (setf l_begin (JR.indexOf l_replace l_key l_index))
                (if (/= l_begin (JR.i32 (- 1)))
                    (progn
                    (JR.println (JR.lexicalField this 'f_FOUND_KEY))
                    (setf l_end (JR.i32 (+ (JR.indexOf l_replace 10 (JR.i32 (+ l_begin (length l_key)))) 1)))
                    (if (>= l_end 0)
                        (progn
                        (jm_append_1 l_newStringBuffer (JR.substring l_replace 0 l_begin))
                        (setf l_index (jm_length_0 l_newStringBuffer))
                        (jm_append_1 l_newStringBuffer (JR.substring l_replace l_end (length l_replace)))
                        (setf l_replace (jm_toString_0 l_newStringBuffer))
                        (setf l_totalNumberOfReplaces (JR.i32 (+ l_totalNumberOfReplaces 1))))))
                    (progn
                    (cl-return-from jbreak)))))))
                (setf l_index2 (JR.i32 (+ l_index2 1))))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_REPLACE))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Total Number Of Replaces: " (JR.str l_totalNumberOfReplaces)) this (JR.lexicalField this 'f_ALL))))
        (cl-return-from jreturn l_replace))))

    
(defun Replace.jm_main_1 (l_args)
  (let (l_stringUtil l_appUrlGlobals l_testString l_replace l_replaceCat)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringUtil (StringUtil.jm_getInstance_0))
            (setf l_appUrlGlobals (AppUrlGlobals.jnew_0))
            (jm_setWebappPath_1 l_appUrlGlobals "G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools")
            (URLGLOBALS.jm_init_1 l_appUrlGlobals)
            (setf l_testString (JR.unescape "\\\"super gun\\\" big tank \\\"goodgunriflegun"))
            (setf l_replace (Replace.jnew_2 "gun" "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz"))
            (JR.println (JR.concat "Old String: " l_testString))
            (setf l_testString (jm_all_1 l_replace l_testString))
            (JR.println (JR.concat "New String: " l_testString))
            (setf l_replaceCat (Replace.jnew_2 "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz" (slot-value l_stringUtil 'f_EMPTY_STRING)))
            (setf l_testString (jm_all_1 l_replaceCat l_testString))
            (JR.println (JR.concat "New String: " l_testString))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            nil)) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "Replace" "org.allbinary.logic.string.regex.replace")

